From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.pysdl3: allow update script to update docfiles
Date: Mon, 04 May 2026 07:57:14 +0000
Message-ID: <516273.rc3180101058@nixpkgs.nixlore.dev>
In-Reply-To: <516273.patch.155db599e11a@nixpkgs.nixlore.dev>
References: <516273@nixpkgs.nixlore.dev> <516273.patch.155db599e11a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516273#discussion_r3180101058
X-GitHub-Login: jansol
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

In interest of forcing the docs version to get updated in lockstep with the main package it would be most elegant to pass the version to the doc packages as an argument instead of redefining it there. But I don't know if that would confuse the bot 😔 Either way it's probably best to get a hold of the bot maintainers and get a recommendation straight from the horse's mouth.
