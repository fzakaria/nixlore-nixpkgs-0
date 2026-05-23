From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGoModule: supported structuredAttrs with subPackages
Date: Sat, 23 May 2026 22:19:02 +0000
Message-ID: <519903.rc3293556164@nixpkgs.nixlore.dev>
In-Reply-To: <519903.patch.f52e868a2efa@nixpkgs.nixlore.dev>
References: <519903@nixpkgs.nixlore.dev> <519903.patch.f52e868a2efa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519903#discussion_r3293556164
X-GitHub-Login: MattSturgeon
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

Part of the reason a package may prefer `__structuredAttrs` is to properly support list elements that contain whitespace.

Here, you take a proper array and print it out again as a space separated list, potentially losing information.

Is that a non-issue for go sub-packages?
