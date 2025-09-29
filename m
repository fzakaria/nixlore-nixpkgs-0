From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] emacsPackages.cask: 0.9.0 -> 0.9.1
Date: Mon, 29 Sep 2025 08:48:44 +0000
Message-ID: <445674.rc2387173901@nixpkgs.nixlore.dev>
In-Reply-To: <445674.patch.d9734a731a16@nixpkgs.nixlore.dev>
References: <445674@nixpkgs.nixlore.dev> <445674.patch.d9734a731a16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445674#discussion_r2387173901
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/package.nix
> @@ -4,68 +4,101 @@
> [...]
> +    nixpkg-dependencies = getAllDependenciesOfPkg finalAttrs.finalPackage;
> +    load-path-mod = builtins.concatStringsSep " " (map formatLoadPath nixpkg-dependencies);
> +    native-load-path-mod = builtins.concatStringsSep " " (map formatNativeLoadPath nixpkg-dependencies);
> +    emacs-builtin-deps = [
> +      "cl-lib"
> +      "eieio"
> +    ];
> +    deps-mod = builtins.concatStringsSep " " (

The convention is to use camelCase: `load-path-mod` -> `loadPathMod`.

BTW, I personally prefer `loadPaths` over `loadPathMod` and `nativeLoadPaths` over `nativeLoadPathMod`.
