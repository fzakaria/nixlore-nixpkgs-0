From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yasashisa-gothic: use installFonts
Date: Tue, 08 Sep 2026 21:39:44 +0000
Message-ID: <561422.rc3962504610@nixpkgs.nixlore.dev>
In-Reply-To: <561422.rc3962474622@nixpkgs.nixlore.dev>
References: <561422@nixpkgs.nixlore.dev> <561422.rc3962474622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561422#discussion_r3962504610
X-GitHub-Login: iedame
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

@pancaek I guess we would need https://github.com/NixOS/nixpkgs/pull/513516 for this one?
