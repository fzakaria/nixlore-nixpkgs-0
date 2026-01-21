From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quickemu: 4.9.7 -> 4.9.7-unstable-2025-12-10
Date: Wed, 21 Jan 2026 16:32:07 +0000
Message-ID: <470750.rc2713375702@nixpkgs.nixlore.dev>
In-Reply-To: <470750.patch.c4e1b8157eac@nixpkgs.nixlore.dev>
References: <470750@nixpkgs.nixlore.dev> <470750.patch.c4e1b8157eac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470750#discussion_r2713375702
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quickemu/package.nix b/pkgs/by-name/qu/quickemu/package.nix
> @@ -83,6 +74,9 @@ stdenv.mkDerivation (finalAttrs: {
>        -e 's/Icon=.*qemu.svg/Icon=qemu/' \
>        -e 's,\[ -x "\$(command -v smbd)" \],true,' \
>        quickemu
> +
> +    # Patch version to match package version
> +    sed -i "s|readonly VERSION=\"4.9.8\"|readonly VERSION=\"${finalAttrs.version}\"|" quickemu

This should be using substituteInPlace
