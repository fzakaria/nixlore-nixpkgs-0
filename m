From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] inconsolata-lgc: 1.3 -> 2.200, modernize
Date: Sat, 23 May 2026 16:26:19 +0000
Message-ID: <523106.rc3293127548@nixpkgs.nixlore.dev>
In-Reply-To: <523106.patch.71616ee9c303@nixpkgs.nixlore.dev>
References: <523106@nixpkgs.nixlore.dev> <523106.patch.71616ee9c303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523106#discussion_r3293127548
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inconsolata-lgc/package.nix b/pkgs/by-name/in/inconsolata-lgc/package.nix
> @@ -2,59 +2,109 @@
> [...]
>    fetchFromGitHub,
> -  fontforge,
> +  python3,
> +  installFonts,
> +  ruby,
> +  ttfautohint-nox,
> +  nix-update-script,
> +  fontFormats ? [ ],

while empty list implies building all formats, i'm not satisfied with the mess it creates

`$ tree -a result*`
```
result
└── share
    ├── doc
    │   └── inconsolata-lgc-2.200
    │       ├── OFL.txt
    │       └── README.md
    └── fonts
        ├── opentype
        │   ├── Inconsolata-LGC-BoldItalic.otf
        │   ├── Inconsolata-LGC-Bold.otf
        │   ├── Inconsolata-LGC-Italic.otf
        │   └── Inconsolata-LGC.otf
        ├── truetype
        │   ├── Inconsolata-LGC-Bold-Hinted.ttf
        │   ├── Inconsolata-LGC-BoldItalic-Hinted.ttf
        │   ├── Inconsolata-LGC-BoldItalic.ttc
        │   ├── Inconsolata-LGC-BoldItalic.ttf
        │   ├── Inconsolata-LGC-Bold.ttc
        │   ├── Inconsolata-LGC-Bold.ttf
        │   ├── Inconsolata-LGC-Hinted.ttf
        │   ├── Inconsolata-LGC-Italic-Hinted.ttf
        │   ├── Inconsolata-LGC-Italic.ttc
        │   ├── Inconsolata-LGC-Italic.ttf
        │   ├── Inconsolata-LGC.ttc
        │   ├── Inconsolata-LGC.ttf
        │   ├── Inconsolata-LGC-Variable-Italic.ttf
        │   └── Inconsolata-LGC-Variable.ttf
        └── woff2
            ├── Inconsolata-LGC-BoldItalic.woff2
            ├── Inconsolata-LGC-Bold.woff2
            ├── Inconsolata-LGC-Italic.woff2
            └── Inconsolata-LGC.woff2

8 directories, 24 files
```
(just realized that `woff` isn't among the defaults, but anyway)
even building both TTF (unhinted) and OTF (which the original recipe did) is messy in my opinion, so I wonder what defaults to set here:
- "ttf" (unhinted TTF)
- "hintedttf"
- "otf"
- "ttc"
- "variable"
