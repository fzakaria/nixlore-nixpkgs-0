From: "leana8959" <leana8959@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] noto-fonts-cjk-serif: use installFonts, finalAttrs and rootDir
Date: Sun, 26 Apr 2026 09:09:03 +0000
Message-ID: <513540.rc3143254511@nixpkgs.nixlore.dev>
In-Reply-To: <513540.patch.c60868591958@nixpkgs.nixlore.dev>
References: <513540@nixpkgs.nixlore.dev> <513540.patch.c60868591958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513540#discussion_r3143254511
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noto-fonts-cjk-serif/package.nix b/pkgs/by-name/no/noto-fonts-cjk-serif/package.nix
> @@ -2,33 +2,30 @@
> [...]
> -      font-path = if static then "Serif/OTC/*.ttc" else "Serif/Variable/OTC/*.otf.ttc";
> -    in
> -    ''
> -      install -m444 -Dt $out/share/fonts/opentype/noto-cjk ${font-path}
> -    '';
> +  sourceRoot = "source/${if static then "Serif/OTC" else "Serif/Variable/OTC"}";
> +
> +  nativeBuildInputs = [ installFonts ];

I built the package, after this commit the produced derivation is different from the previously derivation.

Is it expected that we install the `truetype` fonts instead of the `opentype` ones?

Previously:
```bash
$ pwd
/nix/store/l9nnll6npr8fccdcahiifn86gssmz125-noto-fonts-cjk-serif-2.003
$ tree .
[dr-xr-xr-x   10]  .
└── [dr-xr-xr-x   10]  share
    └── [dr-xr-xr-x   16]  fonts
        └── [dr-xr-xr-x   16]  opentype
            └── [dr-xr-xr-x   46]  noto-cjk
                └── [-r--r--r--  55M]  NotoSerifCJK-VF.otf.ttc
```

Current:
```bash
$ pwd
/nix/store/l9nnll6npr8fccdcahiifn86gssmz125-noto-fonts-cjk-serif-2.003
$ tree .
[dr-xr-xr-x   10]  .
└── [dr-xr-xr-x   10]  share
    └── [dr-xr-xr-x   16]  fonts
        └── [dr-xr-xr-x   92]  truetype
            ├── [-r--r--r--  55M]  NotoSerifCJK-VF.otf.ttc
            └── [-r--r--r--  59M]  NotoSerifCJK-VF.ttf.ttc
