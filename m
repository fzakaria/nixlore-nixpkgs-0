From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGoModule: supported structuredAttrs with subPackages
Date: Sun, 24 May 2026 01:09:58 +0000
Message-ID: <519903.rc3293710116@nixpkgs.nixlore.dev>
In-Reply-To: <519903.rc3293556164@nixpkgs.nixlore.dev>
References: <519903@nixpkgs.nixlore.dev> <519903.rc3293556164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519903#discussion_r3293710116
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
> @@ -320,10 +320,15 @@ lib.extendMkDerivation {
> [...]
> +
> +                # Support strucuredAttrs, they are not space seperated
> +                local -a subPackagesArray
> +                concatTo subPackagesArray subPackages
> +
> +                # Outputs each element prefixed with './' if the array is not empty
> +                if [[ ''${#subPackagesArray[@]} -gt 0 ]]; then
> +                  echo "''${subPackagesArray[*]/#/./}"

I know it's a bad idea, but it is better than it is currently where it only prints the first element. I'm not a Go expert, I'm a stdenv pseudo-expert, and just trying to help the Go folks out. 

Unfortunately this specific function is part of the `buildGoModule` public API AFAICT, specifically users can redefine it. 

Poking around spaces don't seem to be banned explicitly, but they are known to cause issues on tools including some official Go tools. So I'd say if someone does have spaces it's a "stop hitting yourself" problem.
