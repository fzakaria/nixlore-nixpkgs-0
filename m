From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lx-music-desktop: add desktop item and icons
Date: Sun, 21 Dec 2025 15:42:56 +0000
Message-ID: <472389.rc2637905820@nixpkgs.nixlore.dev>
In-Reply-To: <472389.patch.fe6705cbce4a@nixpkgs.nixlore.dev>
References: <472389@nixpkgs.nixlore.dev> <472389.patch.fe6705cbce4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472389#discussion_r2637905820
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lx/lx-music-desktop/package.nix b/pkgs/by-name/lx/lx-music-desktop/package.nix
> @@ -26,6 +28,28 @@ buildNpmPackage rec {
> [...]
> +      desktopName = "LX Music Desktop";
> +      exec = pname;
> +      genericName = "Music Player";
> +      icon = pname;
> +      mimeTypes = [ "x-scheme-handler/lxmusic" ];
> +      name = pname;
> +      startupNotify = false;
> +      startupWMClass = pname;

Please don't reference `pname` in this way, as it makes little difference.

For example, you wrote `icon = pname` here but icon name is set explicitly below.
