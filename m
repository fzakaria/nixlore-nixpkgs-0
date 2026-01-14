From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/37] qt5.qtwebengine: drop
Date: Wed, 14 Jan 2026 23:21:15 +0000
Message-ID: <480196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480196
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

WIP, eval errors are currently expected.

Full list of things still using qt5 webengine, some covered already:
```
/nix/store/36l5ynd0x74m5rhmb2g3n08jn134y51q-qtwebengine-5.15.19.drv x86_64-linux 39
/nix/store/935yax89w09yi3nzh0xf2vqz9jvbdr70-python3.13-pyqtwebengine-5.15.7.drv x86_64-linux 8
/nix/store/4jjjnig0ls3lrzzms3mc8bh11qgbfkxj-python3.14-pyqtwebengine-5.15.7.drv x86_64-linux 4
/nix/store/gnk3ax4askk66zbfsy2bbakd3jbksv3q-qtwebview-5.15.18.drv x86_64-linux 2
/nix/store/f1hicibxbad175j81s4ms7n244w4mdhs-clipgrab-3.9.7.drv x86_64-linux 1
/nix/store/zj35an06yx7xqc4il35arby6xk21g6rn-deltatouch-2.25.1.drv x86_64-linux 1
/nix/store/jlk3f5h9zk30b70jmq2slijzha2hfn6y-eagle-9.6.2.drv x86_64-linux 1
/nix/store/faxwwvn8fmha2758p88hbcclzcj72ij3-gfie-4.2.drv x86_64-linux 1
/nix/store/7s7br5awbfyddn413a91nyxxbj5dxvvq-gitqlient-1.6.3.drv x86_64-linux 1
/nix/store/kq2fxng9lgyvrxqjk3kfcs64avg4agcx-globalprotect-openconnect-1.4.9.drv x86_64-linux 1
/nix/store/w3v5964cv5v6fbdipbpdqc3wznd8n7bf-gpsbabel-1.8.0.drv x86_64-linux 1
/nix/store/4c788h851q43gbham72x90hix63fswcn-huggle-3.4.13.drv x86_64-linux 1
/nix/store/h41ykjndad9iz88zfjm9zrjsp1d1nqbv-kchmviewer-8.0.drv x86_64-linux 1
/nix/store/fzh6sdsr8n4ka2p42lcp2zl903vg9dns-kdeltachat-unstable-2024-01-14.drv x86_64-linux 1
/nix/store/yn3h4b9gwiavybpcwc7haji633lxiy2k-lgogdownloader-3.18.drv x86_64-linux 1
/nix/store/35hd5qf1z493r7gpc1f1arqq6lv2qw8s-morph-browser-1.99.1.drv x86_64-linux 1
/nix/store/ns5vdy0mvayp04ay093yrinj48iqk6gf-luminance-hdr-2.6.1.1.drv x86_64-linux 1
/nix/store/z0f8qc6in4ckb91sjpyf7kb4p8gm2gfa-MellowPlayer-3.6.8.drv x86_64-linux 1
/nix/store/jg7gwq0jx6gsk4jvcpq3vwajiz0j02ws-mindforger-2.0.0.drv x86_64-linux 1
/nix/store/kd69d895jxpi7yqsbryi80w41p8if2ms-nmapsi4-0.5-alpha2.drv x86_64-linux 1
/nix/store/p603g0r6f8cibj1if90l2xvlp284nayg-notepadqq-2.0.0-beta.drv x86_64-linux 1
/nix/store/l3sl0nzaxlyx0ylpq22kq2bd39109x9y-psi-1.5.drv x86_64-linux 1
/nix/store/jd7idjg0mdg4dfniqq5fhd0j17ri15lp-qsyncthingtray-0.5.8.drv x86_64-linux 1
/nix/store/arfw1c5xlzqaa3k7ha7vivrs003l3v0r-qutebrowser-qt5-3.6.3.drv x86_64-linux 1
/nix/store/8kl3i7vbhijrhjafqjxzk8bfy9dvz1hj-semantik-1.2.10.drv x86_64-linux 1
/nix/store/w9gx8jmbsyf9n0f830w35m3zjryx4klw-stremio-shell-4.4.168.drv x86_64-linux 1
/nix/store/my963mvl31b0k0pvc0ykww4wpj3c3xyl-teamspeak3-3.6.2.drv x86_64-linux 1
/nix/store/ghlfj21dqfsnwkm3zdgx4vi47anvgpsz-whatsie-4.16.3.drv x86_64-linux 1
/nix/store/5bcbshq4vxis4fwgagpp8vrb5pbnbdxi-yacas-1.9.1.drv x86_64-linux 1
```
- [x] yacas: disable gui
- [x] spyder: figure out why kernels don't load
- [x] frescobaldi: https://github.com/NixOS/nixpkgs/pull/487224
- [x] qutebrowser: https://github.com/NixOS/nixpkgs/pull/487217
- [x] webmacs: https://github.com/NixOS/nixpkgs/pull/486693
- [x] morph: https://github.com/NixOS/nixpkgs/pull/467662, https://github.com/NixOS/nixpkgs/pull/505387
- [x] pyqt5-stubs: drop
- [x] mnemosyne: clean up, fix wrapper to be qt6
- [x] spyder: https://github.com/NixOS/nixpkgs/pull/487941
- [x] gpsbabel: disable gui
- [x] gitqlient: update to qt6, cmake and unbreak
- [x] qsyncthingtray: https://github.com/NixOS/nixpkgs/pull/484956
- [x] stremio: https://github.com/NixOS/nixpkgs/pull/468728, https://github.com/NixOS/nixpkgs/pull/489416
- [ ] globalprotect-openconnect: #505440

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/480196
base-commit: b271fb1d9199f30d70c6d089b963e798ffbb78fa
