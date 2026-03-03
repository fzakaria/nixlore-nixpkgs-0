From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] various: use installFonts hook
Date: Tue, 03 Mar 2026 20:46:35 +0000
Message-ID: <495715.rc2880400248@nixpkgs.nixlore.dev>
In-Reply-To: <495715.rc2877974253@nixpkgs.nixlore.dev>
References: <495715@nixpkgs.nixlore.dev> <495715.rc2877974253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495715#discussion_r2880400248
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/vollkorn/package.nix b/pkgs/by-name/vo/vollkorn/package.nix
> @@ -16,13 +17,13 @@ stdenvNoCC.mkDerivation rec {
> [...]
>      runHook preInstall
>  
>      mkdir -pv $out/share/{doc/${pname}-${version},fonts/{opentype,truetype,WOFF,WOFF2}}
>      cp -v {Fontlog,OFL-FAQ,OFL}.txt $out/share/doc/${pname}-${version}/
> -    cp -v PS-OTF/*.otf $out/share/fonts/opentype
> -    cp -v TTF/*.ttf $out/share/fonts/truetype
>      cp -v WOFF/*.woff $out/share/fonts/WOFF
>      cp -v WOFF2/*.woff2 $out/share/fonts/WOFF2

That's what I thought as well, but for some reason, woff and woff2 files aren't copied by `installFonts`.
