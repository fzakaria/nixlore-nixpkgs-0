From: "knl" <knl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prek: init at 0.1.6
Date: Tue, 09 Sep 2025 07:02:41 +0000
Message-ID: <436754.rc2332235587@nixpkgs.nixlore.dev>
In-Reply-To: <436754.rc2332180346@nixpkgs.nixlore.dev>
References: <436754@nixpkgs.nixlore.dev> <436754.rc2332180346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436754#discussion_r2332235587
X-GitHub-Login: knl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prek/package.nix b/pkgs/by-name/pr/prek/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +  fetchFromGitHub,
> +  rustPlatform,
> +  git,
> +  python312,
> +  python313,
> +}:
> +
> +rustPlatform.buildRustPackage (rec {

Hi @marcusramberg thanks for looking into this PR! I'm seeing some strange errors, completely unrelated to my changes, when trying to run nixpkgs-review on my mac:
```
$ nix-env --extra-experimental-features no-url-literals --option system aarch64-darwin -f <nixpkgs> --nix-path nixpkgs=/Users/nknezevi1/.cache/nixpkgs-review/pr-436754-2/nixpkgs nixpkgs-overlays=/tmp/tmpp_kb3wbu -qaP --xml --out-path --show-trace --no-allow-import-from-derivation
error:
       … while querying the derivation named 'chicken-glut-1.20'

       … while calling the 'getAttr' builtin
         at <nix/derivation-internal.nix>:50:17:
           49|     value = commonAttrs // {
           50|       outPath = builtins.getAttr outputName strict;
             |                 ^
           51|       drvPath = strict.drvPath;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'chicken-glut-1.20'
         whose name attribute is located at /Users/nknezevi1/.cache/nixpkgs-review/pr-436754-2/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:538:13

       … while evaluating attribute 'CSC_OPTIONS' of derivation 'chicken-glut-1.20'
         at /Users/nknezevi1/.cache/nixpkgs-review/pr-436754-2/nixpkgs/pkgs/development/compilers/chicken/5/overrides.nix:27:5:
           26|   addToCscOptions = opt: old: {
           27|     CSC_OPTIONS = lib.concatStringsSep " " ([ old.CSC_OPTIONS or "" ] ++ lib.toList opt);
             |     ^
           28|   };

       … while calling the 'concatStringsSep' builtin
         at /Users/nknezevi1/.cache/nixpkgs-review/pr-436754-2/nixpkgs/pkgs/development/compilers/chicken/5/overrides.nix:27:19:
           26|   addToCscOptions = opt: old: {
           27|     CSC_OPTIONS = lib.concatStringsSep " " ([ old.CSC_OPTIONS or "" ] ++ lib.toList opt);
             |                   ^
           28|   };

       … while evaluating a path segment
         at /Users/nknezevi1/.cache/nixpkgs-review/pr-436754-2/nixpkgs/pkgs/development/compilers/chicken/5/overrides.nix:94:10:
           93|     // (addToCscOptions [
           94|       "-I${(lib.getDev pkgs.libglut)}/include"
             |          ^
           95|       "-I${(lib.getDev pkgs.libGL)}/include"

       error: cannot coerce null to a string: null
```
One quick search in issues suggested that finalAttrs.src.tag could be a culprit, but turns out no. As I was using this PR for testing, these changes seeped in. I've turned it into draft, until I fix all the issues, so you don't waste time.
