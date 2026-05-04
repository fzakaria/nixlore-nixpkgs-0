From: "alfarelcynthesis" <alfarelcynthesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.pysdl3: allow update script to update docfiles
Date: Mon, 04 May 2026 13:50:02 +0000
Message-ID: <516273.rc3182002100@nixpkgs.nixlore.dev>
In-Reply-To: <516273.rc3180101058@nixpkgs.nixlore.dev>
References: <516273@nixpkgs.nixlore.dev> <516273.rc3180101058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516273#discussion_r3182002100
X-GitHub-Login: alfarelcynthesis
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

I do agree it's best to get someone who knows how to get the bot behaving in practice to at least take a look.
