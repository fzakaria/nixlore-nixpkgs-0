From: "onelocked" <onelocked@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weather-icons: use installFonts
Date: Mon, 07 Sep 2026 00:10:29 +0000
Message-ID: <560637.c5563252557@nixpkgs.nixlore.dev>
In-Reply-To: <560637@nixpkgs.nixlore.dev>
References: <560637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560637#issuecomment-5563252557
X-GitHub-Login: onelocked
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

switched `rec` to `finalAttrs`. 

I have also decided to include webfonts, thanks to @pancaek for bringing that up in #560702. 

I had to do a postPatch to remove the `_docs/gh-pages` directory that had duplicated fonts and additionally it had FontAwesome there for some reason. 

So now the tree looks like this
```
result
└── share
    └── fonts
        ├── opentype
        │   └── weathericons-regular.otf
        └── truetype
            └── weathericons-regular-webfont.ttf
```
```
result-webfont
└── share
    └── fonts
        ├── woff
        │   └── weathericons-regular-webfont.woff
        └── woff2
            └── weathericons-regular-webfont.woff2
```
