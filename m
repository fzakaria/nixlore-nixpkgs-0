From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] various: use installFonts hook
Date: Mon, 09 Mar 2026 08:31:16 +0000
Message-ID: <495715.r3913702301@nixpkgs.nixlore.dev>
In-Reply-To: <495715@nixpkgs.nixlore.dev>
References: <495715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495715#pullrequestreview-3913702301
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

- `helvetica-neue-lt-std`:
  `share/fonts/opentype/` contains extraneous files starting with `._` (for example, `share/fonts/opentype/._HelveticaNeueLTStd-Bd.otf`).
  It seems to be macOS things.

- `vollkorn`:
  Missing `share/doc/`, `*.woff`, and `*.woff2`.

I made a small script to check regressions:
```bash
FONT_PACKAGES="amiri helvetica-neue-lt-std hermit khmeros league-gothic league-spartan liberastika liberation-sans-narrow libre-franklin linja-pi-pu-lukin penna rounded-mgenplus shabnam-fonts ubuntu-classic vollkorn font-awesome_4 font-awesome_5 font-awesome_6 font-awesome_7 nerd-fonts._0xproto nerd-fonts._3270 nerd-fonts.adwaita-mono nerd-fonts.agave nerd-fonts.anonymice nerd-fonts.arimo nerd-fonts.atkynson-mono nerd-fonts.aurulent-sans-mono nerd-fonts.bigblue-terminal nerd-fonts.bitstream-vera-sans-mono nerd-fonts.blex-mono nerd-fonts.caskaydia-cove nerd-fonts.caskaydia-mono nerd-fonts.code-new-roman nerd-fonts.comic-shanns-mono nerd-fonts.commit-mono nerd-fonts.cousine nerd-fonts.d2coding nerd-fonts.daddy-time-mono nerd-fonts.dejavu-sans-mono nerd-fonts.departure-mono nerd-fonts.droid-sans-mono nerd-fonts.envy-code-r nerd-fonts.fantasque-sans-mono nerd-fonts.fira-code nerd-fonts.fira-mono nerd-fonts.geist-mono nerd-fonts.go-mono nerd-fonts.gohufont nerd-fonts.hack nerd-fonts.hasklug nerd-fonts.heavy-data nerd-fonts.hurmit nerd-fonts.im-writing nerd-fonts.inconsolata nerd-fonts.inconsolata-go nerd-fonts.inconsolata-lgc nerd-fonts.intone-mono nerd-fonts.iosevka nerd-fonts.iosevka-term nerd-fonts.iosevka-term-slab nerd-fonts.jetbrains-mono nerd-fonts.lekton nerd-fonts.liberation nerd-fonts.lilex nerd-fonts.martian-mono nerd-fonts.meslo-lg nerd-fonts.monaspace nerd-fonts.monofur nerd-fonts.monoid nerd-fonts.mononoki nerd-fonts.m+ nerd-fonts.noto nerd-fonts.open-dyslexic nerd-fonts.overpass nerd-fonts.profont nerd-fonts.proggy-clean-tt nerd-fonts.recursive-mono nerd-fonts.roboto-mono nerd-fonts.shure-tech-mono nerd-fonts.sauce-code-pro nerd-fonts.space-mono nerd-fonts.symbols-only nerd-fonts.terminess-ttf nerd-fonts.tinos nerd-fonts.ubuntu nerd-fonts.ubuntu-mono nerd-fonts.ubuntu-sans nerd-fonts.victor-mono nerd-fonts.zed-mono source-han-sans source-han-serif source-han-mono source-han-sans-vf-otf source-han-sans-vf-ttf source-han-serif-vf-otf source-han-serif-vf-ttf"

mkdir -p results_master results_pr

gh pr checkout 495715

for i in $FONT_PACKAGES
do
  nix-build -I nixpkgs=. --keep-failed --keep-going --show-trace -o results_pr/"$i" -A pkgs."$i"
done

git checkout master

for i in $FONT_PACKAGES
do
  nix-build -I nixpkgs=. --keep-failed --keep-going --show-trace -o results_master/"$i" -A pkgs."$i"
done

for i in $FONT_PACKAGES
do
  echo "$i"
  GIT_PAGER= git diff --no-index --word-diff --word-diff-regex='[-a-zA-Z0-9._]+' <(cd results_master; find -L "$i" -type f | sort) <(cd results_pr; find -L "$i" -type f | sort)
  echo
done
```
