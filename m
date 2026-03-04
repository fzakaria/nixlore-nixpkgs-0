From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] various: use installFonts hook
Date: Wed, 04 Mar 2026 08:49:56 +0000
Message-ID: <495715.rc2882555102@nixpkgs.nixlore.dev>
In-Reply-To: <495715.rc2877974253@nixpkgs.nixlore.dev>
References: <495715@nixpkgs.nixlore.dev> <495715.rc2877974253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495715#discussion_r2882555102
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

> Have you added `"webfont"` to `outputs`?

Yes, the `WOFF` and `WOFF2` directory are created but with nothing in them.

```
result/
└── share
    ├── doc
    │   └── vollkorn-4.105
    │       ├── Fontlog.txt
    │       ├── OFL-FAQ.txt
    │       └── OFL.txt
    └── fonts
        ├── opentype
        │   ├── Vollkorn-BlackItalic.otf
        │   ├── Vollkorn-Black.otf
        │   ├── Vollkorn-BoldItalic.otf
        │   ├── Vollkorn-Bold.otf
        │   ├── Vollkorn-ExtraBoldItalic.otf
        │   ├── Vollkorn-ExtraBold.otf
        │   ├── Vollkorn-Italic.otf
        │   ├── Vollkorn-MediumItalic.otf
        │   ├── Vollkorn-Medium.otf
        │   ├── Vollkorn-Regular.otf
        │   ├── Vollkorn-SemiBoldItalic.otf
        │   └── Vollkorn-SemiBold.otf
        ├── truetype
        │   ├── Vollkorn-BlackItalic.ttf
        │   ├── Vollkorn-Black.ttf
        │   ├── Vollkorn-BoldItalic.ttf
        │   ├── Vollkorn-Bold.ttf
        │   ├── Vollkorn-ExtraBoldItalic.ttf
        │   ├── Vollkorn-ExtraBold.ttf
        │   ├── Vollkorn-Italic.ttf
        │   ├── Vollkorn-MediumItalic.ttf
        │   ├── Vollkorn-Medium.ttf
        │   ├── Vollkorn-Regular.ttf
        │   ├── Vollkorn-SemiBoldItalic.ttf
        │   └── Vollkorn-SemiBold.ttf
        ├── WOFF
        └── WOFF2

9 directories, 27 files
```
