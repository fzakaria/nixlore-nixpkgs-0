From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGoModule: supported structuredAttrs with subPackages
Date: Sun, 24 May 2026 01:13:00 +0000
Message-ID: <519903.rc3293712487@nixpkgs.nixlore.dev>
In-Reply-To: <519903.rc3293556164@nixpkgs.nixlore.dev>
References: <519903@nixpkgs.nixlore.dev> <519903.rc3293556164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519903#discussion_r3293712487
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

If the API should change, someone more knowledgeable of Go and the usage of buildGoModule should either do it or let me know.
