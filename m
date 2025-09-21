From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/99] cudaPackages: build redists from manifests and add CUDA 13
Date: Sun, 21 Sep 2025 09:19:49 +0000
Message-ID: <437723.rc2366142898@nixpkgs.nixlore.dev>
In-Reply-To: <437723.rc2361011957@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev> <437723.rc2361011957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723#discussion_r2366142898
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
> @@ -311,6 +357,8 @@ in
>      warnings = optionals config.warnUndeclaredOptions (
>        mapAttrsToList (k: v: "undeclared Nixpkgs option set: config.${k}") config._undeclared or { }
>      );
> +
> +    allowlistedLicenses = lib.mkIf config.cudaSupport cudaLicenses;

> Maybe option should be named unfreeCudaSupport to make it obvious without having to read the docs

Fair... it seems we won't get around introducing more options, and we have to keep the old one because we've advertised it for a long time. Still, outside this thread we had a notion of introducing a subgroup of options:
```
cuda.enable
cuda.capabilities
cuda.acceptTerms
...
```
Unlike shorthands such as `pkgsCuda`, we want options disentangled... `pkgsCudaUnfree`? Nah, you know what, why don't we go back to the idea of `#legacyPackages.x86_64-linux-unfree`, and add a `flakes-allow-unfree` option to `nix.conf`.

> It would be explicit given the licenses accepted are documented in the description of the cudaSupport option.

By this logic, the option is redundant and we should have `magma-cuda` buildable in the vanilla pkgs, because we can just add documentation to its meta. In fact we already do add a notice to all of `cudaPackages.*`: https://search.nixos.org/packages?channel=unstable&show=cudaPackages.cuda_nvcc&query=nvcc.

I'd ask how often do you read the description fields in `pkgs/top-level/config.nix` but you're literally the last person to edit the file 😅

> That is the case with Nixpkgs variants, as only they have access to nixpkgsFun. They exist purely as convenience attributes

They are surely used that way... but they do (normally) have consumers in `pkgs/` or, at least, in `pkgs/test`, and that's what I'd rather call their purpose? An implementation detail that ends up being used as a convenience for the lack of a dedicated frontend.

> It is still possible to prove this, but it would require more work (an expression or script which runs over the closure given meta has all the data necessary to determine that) given evaluation won’t fail with an error. I agree that is concerning and problematic.

This is quite optimistic! I don't believe we can compute or even meaningfully describe an "eval-time closure": we can't get the set of "all `attrs` ever passed to `mkDerivation`", if we could we'd need to filter out our multiple in-tree `overrideAttrs` crimes... didn't we ourselves just until recently populate `cudaPackages'` `meta` this way too? We can lay hands on store-level closures, for derivations and for outputs, after the `meta`-erasure, so to speak. So at best we can talk about "courtroom proofs", i.e. heuristics rather than mathematical proofs. Right now we can grep, and it's already not trivial:
```bash
$ ag allowUnfree pkgs/ --ignore 'check-meta.nix' --ignore config.nix --ignore 'release*.nix' --ignore examples --color | grep -v 'allowUnfree.*=false'
pkgs/os-specific/linux/nvidia-x11/generic.nix:134:        nixpkgs.config.allowUnfree = true;
pkgs/os-specific/linux/nvidia-x11/generic.nix:138:        allowUnfree = true;
pkgs/misc/logging/beats/7.x.nix:57:    passthru.tests = lib.optionalAttrs config.allowUnfree (
pkgs/development/r-modules/test-evaluation.nix:11:    allowUnfree = true;
pkgs/development/cuda-modules/_cuda/lib/cuda.nix:108:    This function is intended to be provided as `config.allowUnfreePredicate` when `import`-ing Nixpkgs.
pkgs/development/cuda-modules/_cuda/lib/cuda.nix:113:    allowUnfreeCudaPredicate :: (package :: Package) -> Bool
pkgs/development/cuda-modules/_cuda/lib/cuda.nix:116:  allowUnfreeCudaPredicate =
pkgs/development/cuda-modules/_cuda/lib/default.nix:18:    allowUnfreeCudaPredicate
pkgs/tools/misc/logstash/7.x.nix:83:    passthru.tests = lib.optionalAttrs (config.allowUnfree && enableUnfree) (
pkgs/by-name/sl/slack/update.sh:41:if ! nix-build -A slack "$nixpkgs" --arg config '{ allowUnfree = true; }'; then
pkgs/by-name/jo/joypixels/package.nix:50:      nixpkgs.config.allowUnfreePredicate = pkg:
pkgs/by-name/jo/joypixels/package.nix:57:      allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [
pkgs/by-name/st/steam/package.nix:163:      # allowing unfree packages or appropriate `allowUnfreePredicate` rules.
pkgs/by-name/se/segger-jlink/package.nix:40:          nixpkgs.config.allowUnfree = true;
pkgs/by-name/se/segger-jlink/package.nix:44:          allowUnfree = true;
pkgs/by-name/in/input-fonts/package.nix:23:      nixpkgs.config.allowUnfree = true;
pkgs/by-name/in/input-fonts/package.nix:27:      allowUnfree = true;
```
> was a mistake to add ... variants as they are ... don't evaluate without external ... `allowUnfree`

Ah, true... can't leave things like that

> use --impure and lose out on evaluation caching

Disable flakes and save on disk IO. Switch to Lix and get a better speed-up than parallel-eval by removing all of parallel-eval xD
