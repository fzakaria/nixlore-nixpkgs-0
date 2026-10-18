From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] craft-fonts: init at 0.1.0
Date: Sun, 18 Oct 2026 17:00:44 +0000
Message-ID: <572622.rc4307887699@nixpkgs.nixlore.dev>
In-Reply-To: <572622.rc4307389460@nixpkgs.nixlore.dev>
References: <572622@nixpkgs.nixlore.dev> <572622.rc4307389460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572622#discussion_r4307887699
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/craft-fonts/package.nix b/pkgs/by-name/cr/craft-fonts/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ installFonts ];
> +
> +  # The apps read fonts/manifest.txt and the paths it lists from CRAFT_FONTS_DIR,
> +  # so mirror upstream's tree here, pointing at the fonts installFonts installed.
> +  postInstall = ''
> +    cp -r fonts $out/fonts

The end result currently is:

```
 result ⇒ /nix/store/biayvqswgnc4nag0m0hvkjax2lsc42kv-craft-fonts-0-unstable-2026-10-11
├──  fonts
│   ├──  biz-ud-mincho
│   │   ├──  BIZUDMincho-Regular.ttf ⇒ ../../share/fonts/truetype/BIZUDMincho-Regular.ttf
│   │   └──  OFL.txt
│   ├──  biz-ud-pgothic
│   │   ├──  BIZUDPGothic-Bold.ttf ⇒ ../../share/fonts/truetype/BIZUDPGothic-Bold.ttf
│   │   ├──  BIZUDPGothic-Regular.ttf ⇒ ../../share/fonts/truetype/BIZUDPGothic-Regular.ttf
│   │   └──  OFL.txt
│   ├──  manifest.txt
│   ├──  noto-sans-arabic
│   │   ├──  NotoSansArabic.ttf ⇒ ../../share/fonts/truetype/NotoSansArabic.ttf
│   │   └──  OFL.txt
│   ├──  noto-sans-cjk-sc
│   │   ├──  NotoSansCJKsc-Regular.otf ⇒ ../../share/fonts/opentype/NotoSansCJKsc-Regular.otf
│   │   └──  OFL.txt
│   ├──  noto-sans-thai
│   │   ├──  NotoSansThai.ttf ⇒ ../../share/fonts/truetype/NotoSansThai.ttf
│   │   └──  OFL.txt
│   └──  shippori-mincho
│       ├──  OFL.txt
│       └──  ShipporiMincho-Regular.ttf ⇒ ../../share/fonts/truetype/ShipporiMincho-Regular.ttf
└──  share
    ├──  doc
    │   └──  craft-fonts
    │       ├──  ATTRIBUTION.md
    │       ├──  LICENSE-APACHE
    │       ├──  LICENSE-MIT
    │       └──  README.md
    └──  fonts
        ├──  opentype
        │   └──  NotoSansCJKsc-Regular.otf
        └──  truetype
            ├──  BIZUDMincho-Regular.ttf
            ├──  BIZUDPGothic-Bold.ttf
            ├──  BIZUDPGothic-Regular.ttf
            ├──  NotoSansArabic.ttf
            ├──  NotoSansThai.ttf
            └──  ShipporiMincho-Regular.ttf
```

with the older 'simple cp to $out' it is:

```

 result ⇒ /nix/store/2010j087dd5z5h2mkw6ahk9369d01gfa-craft-fonts-0-unstable-2026-10-11
├──  fonts
│   ├──  biz-ud-mincho
│   │   ├──  BIZUDMincho-Regular.ttf
│   │   └──  OFL.txt
│   ├──  biz-ud-pgothic
│   │   ├──  BIZUDPGothic-Bold.ttf
│   │   ├──  BIZUDPGothic-Regular.ttf
│   │   └──  OFL.txt
│   ├──  manifest.txt
│   ├──  noto-sans-arabic
│   │   ├──  NotoSansArabic.ttf
│   │   └──  OFL.txt
│   ├──  noto-sans-cjk-sc
│   │   ├──  NotoSansCJKsc-Regular.otf
│   │   └──  OFL.txt
│   ├──  noto-sans-thai
│   │   ├──  NotoSansThai.ttf
│   │   └──  OFL.txt
│   └──  shippori-mincho
│       ├──  OFL.txt
│       └──  ShipporiMincho-Regular.ttf
└──  share
    └──  doc
        └──  craft-fonts
            ├──  ATTRIBUTION.md
            ├──  LICENSE-APACHE
            ├──  LICENSE-MIT
            └──  README.md
```

- the OFL.txt files are preserved
- `installFonts` hook is the primary install method, creating the actual files
- symlinks are correctly generated for use by the *craft consumers

So as far as I can tell, all requirements are met.

I'm currently in the process of testing if the symlinks don't break the craft packages. but those rust builds are rather long.
