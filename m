From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.pysdl3: allow update script to update docfiles
Date: Thu, 04 Jun 2026 16:08:22 +0000
Message-ID: <516273.rc3357361623@nixpkgs.nixlore.dev>
In-Reply-To: <516273.rc3180101058@nixpkgs.nixlore.dev>
References: <516273@nixpkgs.nixlore.dev> <516273.rc3180101058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516273#discussion_r3357361623
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysdl3/default.nix b/pkgs/development/python-modules/pysdl3/default.nix
> @@ -15,22 +15,26 @@
> [...]
> +  version = "0.9.11b0";
> +
> +  # These derivations exist solely to make it possible to update them with the update script (<pysdl3>.docfiles.<platform>).
> +  # These are separate files since the update script can only do one hash per version, and requres full derivations with src attributes.
> +  docfiles = {
> +    Linux = callPackage ./docfiles/linux.nix { };
> +    Darwin = callPackage ./docfiles/darwin.nix { };
> +    Windows = callPackage ./docfiles/windows.nix { };

The version should definitely be passed in and than I would recommend a custom update script like pkgs/by-name/ol/olivetin/update.sh or use pkgs/common-updater/combinators.nix.
