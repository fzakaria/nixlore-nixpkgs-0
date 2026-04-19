From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amiberry: 5.7.4 -> 8.1.5
Date: Sun, 19 Apr 2026 09:10:29 +0000
Message-ID: <500194.rc3106557080@nixpkgs.nixlore.dev>
In-Reply-To: <500194.rc3106480560@nixpkgs.nixlore.dev>
References: <500194@nixpkgs.nixlore.dev> <500194.rc3106480560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500194#discussion_r3106557080
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amiberry/package.nix b/pkgs/by-name/am/amiberry/package.nix
> @@ -2,95 +2,70 @@
> [...]
> -  # preventing that fallback.
> +  # https://github.com/BlitterStudio/amiberry/wiki/Amiberry-directories
> +  postPatch = ''
> +    substituteInPlace cmake/SourceFiles.cmake \
> +      --replace-fail "\''${CMAKE_INSTALL_FULL_DATADIR}/\''${PROJECT_NAME}" "$out"
> +  '';
> +
>    installPhase = ''

I've just noticed that they also install their own desktop file so this makes `desktopItems` unnecessary as well.
