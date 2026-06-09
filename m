From: "mjoerg" <mjoerg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] texlive.withPackages: treat texsource containers as regular outputs
Date: Tue, 09 Jun 2026 07:39:35 +0000
Message-ID: <529618.r4456329815@nixpkgs.nixlore.dev>
In-Reply-To: <529618@nixpkgs.nixlore.dev>
References: <529618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529618#pullrequestreview-4456329815
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```shellsession
$ tree $(nix-build --no-build-output --quiet --no-out-link --expr '(import (fetchTarball "https://github.com/NixOS/nixpkgs/archive/7b1eafc41ec72f2d7c73b01619cd9b75b4876b12.tar.gz") {}).texliveMinimal.overrideAttrs { withSources = true; }')/share/texmf/source
/nix/store/g3ggd4dp2181ikcdac0y1rcic5as16zx-texlive-2025-r78234-final-env/share/texmf/source  [error opening dir]

0 directories, 0 files

$ tree $(nix-build --no-build-output --quiet --no-out-link --expr '(import (fetchTarball "https://github.com/NixOS/nixpkgs/archive/64057fb07e6f8f49a62701c4ad741ddd71a2fbec.tar.gz") {}).texliveMinimal.overrideAttrs { withSources = true; }')/share/texmf/source
/nix/store/0bv0hbvxqmbw31aq1vxljnzzfxaka0ch-texlive-2025-r78234-final-env/share/texmf/source
├── generic
│   ├── hyphenex -> /nix/store/xr36mvsd275pnp7xw2p8fprm1vfb1hmr-hyphenex-57387-texsource/source/generic/hyphenex
│   └── hyph-utf8 -> /nix/store/d5ln38zmvvjcqs4bzd9ybcrrgld1fskh-hyph-utf8-74823-texsource/source/generic/hyph-utf8
├── latex
│   ├── amsfonts -> /nix/store/5zdwfmsnzyd9zi95xsgvcbzgzifnlwdz-amsfonts-3.04-texsource/source/latex/amsfonts
│   ├── ifplatform -> /nix/store/da0qs6hz0lvi8rr6imapdk4hrqz0h5bm-ifplatform-0.4a-texsource/source/latex/ifplatform
│   └── mflogo -> /nix/store/i8y1crjgc25lk6csvvs78d1ix097vriz-mflogo-2.0-texsource/source/latex/mflogo
└── luatex -> /nix/store/d5ln38zmvvjcqs4bzd9ybcrrgld1fskh-hyph-utf8-74823-texsource/source/luatex

9 directories, 0 files

```

Reviewed-by: mjoerg <mjoerg@users.noreply.github.com>
