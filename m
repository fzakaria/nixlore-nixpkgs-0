From: "alfarelcynthesis" <alfarelcynthesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.pysdl3: allow update script to update docfiles
Date: Mon, 04 May 2026 13:49:16 +0000
Message-ID: <516273.rc3181997681@nixpkgs.nixlore.dev>
In-Reply-To: <516273.rc3180101058@nixpkgs.nixlore.dev>
References: <516273@nixpkgs.nixlore.dev> <516273.rc3180101058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516273#discussion_r3181997681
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

Unfortunately it definitely would confuse the bot (given it would confuse the update script itself). When it updates the `pysdl3` derivation, it updates the version in that file, which if it was passed through would also "update" the docfiles versions despite the hashes not being updated. If it then checked the docfiles for an update, it would see the up-to-date `pysdl3` version that was passed through and abort before updating the hashes.

The update script seems to only ever update one derivation at a time (version + hash in one file), but I could very easily be missing some way of getting it to behave that way (although I did look around a bit).
