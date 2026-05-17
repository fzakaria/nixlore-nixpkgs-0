From: "ArmelClo" <ArmelClo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal-phosh: 0.49.0 -> 0.55.0
Date: Sun, 17 May 2026 21:34:44 +0000
Message-ID: <521323.rc3255523421@nixpkgs.nixlore.dev>
In-Reply-To: <521323.patch.e722cde4dc57@nixpkgs.nixlore.dev>
References: <521323@nixpkgs.nixlore.dev> <521323.patch.e722cde4dc57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521323#discussion_r3255523421
X-GitHub-Login: ArmelClo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xd/xdg-desktop-portal-phosh/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-phosh/package.nix
> @@ -63,19 +69,15 @@ stdenv.mkDerivation (finalAttrs: {
>    prePatch = ''
>      cp -r ${pfs} subprojects/pfs
>      chmod +w -R subprojects/pfs # Allow patches for subprojects to work
> +    # xdg-desktop-portal-phosh's Cargo.lock closes over pfs and its dependencies,
> +    # making pfs's own lockfile extraneous.
> +    rm subprojects/pfs/Cargo.lock

Neat !
