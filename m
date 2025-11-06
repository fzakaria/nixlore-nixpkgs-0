From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deltatouch: 1.14.3 -> 2.22.0
Date: Thu, 06 Nov 2025 19:38:49 +0000
Message-ID: <457975.rc2500558678@nixpkgs.nixlore.dev>
In-Reply-To: <457975.rc2494089705@nixpkgs.nixlore.dev>
References: <457975@nixpkgs.nixlore.dev> <457975.rc2494089705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457975#discussion_r2500558678
X-GitHub-Login: dotlambda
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

> I had to comment this out to make the build work for me.

I forgot to push a fix for that. It should have been `../assets/deltatouch.svg`.
