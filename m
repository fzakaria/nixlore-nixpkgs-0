From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yasashisa-gothic: use installFonts
Date: Tue, 08 Sep 2026 21:36:05 +0000
Message-ID: <561422.rc3962474622@nixpkgs.nixlore.dev>
In-Reply-To: <561422.patch.53d45a3ce5ef@nixpkgs.nixlore.dev>
References: <561422@nixpkgs.nixlore.dev> <561422.patch.53d45a3ce5ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561422#discussion_r3962474622
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yasashisa-gothic/package.nix b/pkgs/by-name/ya/yasashisa-gothic/package.nix
> @@ -22,18 +23,11 @@ stdenvNoCC.mkDerivation {
> [...]
> -    runHook preInstall
> -
> -    install -Dm444 "07Yasashisa/07やさしさゴシック.ttf" -t "$out/share/fonts/truetype"
> -    install -Dm444 "07Yasashisa/その他-サポート外/OpenType/YasashisaGothic.otf" -t "$out/share/fonts/opentype"
> -
> -    runHook postInstall
> -  '';
> +  nativeBuildInputs = [ installFonts ];

This has a side effect of installing the IPA font bundled in the src, which doesn't really belong to this package. Are there any undocumented arguments to exclude this file in the hook, or maybe you could invoke `installFont` manually?
