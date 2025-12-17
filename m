From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failures: many packages src attribute is a 404
Date: Wed, 17 Dec 2025 12:31:14 +0000
Message-ID: <471645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471645
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm comparing against [this commit](https://github.com/NixOS/nixpkgs/commit/363408f72e48ac11bad96f704929046e83fa6cb2). For me these packages all end up with errors similar to:
```
error: cannot download source from any mirror
error: Cannot build '/nix/store/m4syqxl9mi18l5kwffb7h8k54yix731h-source.drv'.
Reason: builder failed with exit code 1.
Output paths:
/nix/store/c891w9wf81mfir3nnlp27wlbancz6kyl-source
Last 18 log lines:
> structuredAttrs is enabled
>
> trying https://github.com/htop-dev/htop-vim/archive/3.4.0.tar.gz
> % Total % Received % Xferd Average Speed Time Time Time Current
> Dload Upload Total Spent Left Speed
> 0 0 0 0 0 0 0 0 --:--:-- --:--:-- --:--:-- 0
> curl: (22) SSL certificate OpenSSL verify result: unable to get local issuer certificate (20)
> Warning: Problem (retrying all errors). Will retry in 1 second. 3 retries left.
> 0 0 0 0 0 0 0 0 --:--:-- --:--:-- --:--:-- 0
> curl: (22) The requested URL returned error: 404
> Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries
> Warning: left.
> 0 0 0 0 0 0 0 0 --:--:-- --:--:-- --:--:-- 0
> curl: (22) The requested URL returned error: 404
> Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retry left.
> 0 0 0 0 0 0 0 0 --:--:-- --:--:-- --:--:-- 0
> curl: (22) The requested URL returned error: 404
> error: cannot download source from any mirror
For full logs, run:
nix log /nix/store/m4syqxl9mi18l5kwffb7h8k54yix731h-source.drv
```
Here is a list of 137 such packages:
- [ ] afetch
- [x] algol68g
- [ ] android-backup-extractor
- [x] attemptoClex
- [x] barlow
- [x] bdf2psf
- [x] bonnmotion
- [x] breads-ad
- [x] cargo-sync-readme
- [x] cdrdao
- [x] certgraph
- [x] chalk
- [ ] chatgpt-shell-cli
- [x] cider
- [x] clipgrab
- [ ] common-licenses
- [x] computecpp-unwrapped
- [x] cunicu
- [x] cvc4
- [x] deskreen
- [ ] dterm
- [ ] dvb-apps
- [x] engauge-digitizer
- [x] eunomia
- [x] f5_6
- [x] fa_1
- [x] femtolisp
- [x] ferrum
- [ ] fldigi
- [ ] flmsg
- [x] frugal
- [x] gavrasm
- [x] gen-oath-safe
- [x] glabels-qt
- [x] go-cve-search
- [x] gose
- [x] grav
- [x] gtdialog
- [x] guile-sdl2
- [x] hashpump
- [ ] haste-server
- [x] heptabase
- [ ] holochain-launcher
- [ ] hqplayer-desktop
- [x] htop-vim
- [x] ifm
- [ ] inform7
- [x] ios-safari-remote-debug
- [x] khd
- [ ] opencascade-occt (this breaks: kicad-testing, kicad-unstable, kicad, kicad-small, kicad-testing-small)
- [x] kwm
- [x] kzipmix
- [x] lato
- [x] libbfio
- [x] libsvm
- [ ] libusbsio
- [ ] manga-cli
- [x] manrope
- [ ] mars-mips
- [x] mariokart64recomp
- [x] medio
- [x] melete
- [ ] minimacy
- [ ] ministat
- [x] mop
- [x] nacelle
- [x] ndjbdns
- [x] norwester-font
- [x] oam-tools
- [x] office-code-pro
- [ ] openra_2019
- [ ] orangefs
- [x] paper-gtk-theme
- [ ] paratype-pt-mono
- [ ] paratype-pt-sans
- [ ] paratype-pt-serif
- [x] pcapc
- [x] pell
- [x] penna
- [x] percona-toolkit
- [x] polar-bookshelf
- [x] polar-bookshelf1
- [ ] popcorntime
- [ ] pridefetch
- [x] prometheus-node-exporter
- [x] prometheus-shelly-exporter
- [x] pyrseas
- [x] q2pro
- [ ] qcdnum
- [x] qes
- [x] r2mod_cli
- [ ] rita
- [ ] rounded-mgenplus
- [x] route159
- [x] rpPPPoE
- [x] rsibreak
- [ ] rtl-sdr-osmocom
- [x] saxon
- [x] seshat
- [x] shades-of-gray-theme
- [x] shavee
- [ ] shelldap
- [ ] silverfort-client
- [x] simple64-netplay-server
- [x] skeu
- [x] sleek-todo
- [ ] tcpkali
- [x] tdfgo
- [x] teapot
- [x] tenderness
- [ ] tetrio-plus
- [x] tewi-font
- [x] tf2pulumi
- [x] tmux-cssh
- [ ] trinsic-cli
- [x] typodermic-free-fonts
- [x] usync
- [ ] vocproc
- [x] vokoscreen
- [x] waffle
- [ ] whisparr
- [x] wvdial
- [ ] xlockmore
- [ ] yourkit-java
- [ ] youtube-dl
- [ ] youtube-dl-light

This might also be an issue where it makes sense to mass ping maintainers. But as in #471498 I'm pretty reluctant to mass ping maintainers right off the bat.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/471645
