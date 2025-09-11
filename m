From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yandexmusic: init at 5.67.0
Date: Thu, 11 Sep 2025 09:23:53 +0000
Message-ID: <441840.rc2339718800@nixpkgs.nixlore.dev>
In-Reply-To: <441840.rc2339621534@nixpkgs.nixlore.dev>
References: <441840@nixpkgs.nixlore.dev> <441840.rc2339621534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441840#discussion_r2339718800
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yandexmusic/package.nix b/pkgs/by-name/ya/yandexmusic/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +stdenvNoCC.mkDerivation rec {
> +  pname = "yandexmusic";
> +  version = "5.67.0";
> +  src = fetchurl {
> +    url = "https://music-desktop-application.s3.yandex.net/stable/Yandex_Music_amd64_${version}.deb";
> +    hash = "sha256-UyFqM8rNj7Z87VtqN3L3fQY/0UlAgJev3iQ2bGlybVw=";
> +  };
> +

nope, `nix-update` can update package recipes without a `passthru.updateScript`. the passthru is specifically to be used with `nix-shell maintainers/scripts/update.nix`
