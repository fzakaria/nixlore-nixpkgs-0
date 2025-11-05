From: "d2weber" <d2weber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deltatouch: 1.14.3 -> 2.22.0
Date: Wed, 05 Nov 2025 11:35:51 +0000
Message-ID: <457975.rc2494089705@nixpkgs.nixlore.dev>
In-Reply-To: <457975.patch.23bc5f181bd1@nixpkgs.nixlore.dev>
References: <457975@nixpkgs.nixlore.dev> <457975.patch.23bc5f181bd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457975#discussion_r2494089705
X-GitHub-Login: d2weber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deltatouch/package.nix b/pkgs/by-name/de/deltatouch/package.nix
> @@ -32,50 +32,29 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    substituteInPlace deltatouch.desktop.in \
> -      --replace-fail 'Icon=assets/logo.svg' 'Icon=deltatouch'
> -  '';
> -
>    postInstall = ''
> -    # Remove clickable metadata & helpers from out
> -    rm $out/{manifest.json,share/push*}
> +    install -Dt "$out/share/icons/hicolor/scalable/apps" assets/deltatouch.svg

I had to comment this out to make the build work for me. I'm not into nix packaging, but I'm wondering how you can access `assets/deltatouch.svg`, is this just because you checked out the deltatouch repo in the cwd?

Anyway, deltatouch should install the logo. This has also been fixed upstream https://codeberg.org/lk108/deltatouch/pulls/107 (but is not released yet)
