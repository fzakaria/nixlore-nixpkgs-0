From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fetchurl/mirrors: add mirrors for https://kernel.org/pub
Date: Sat, 04 Jul 2026 03:23:56 +0000
Message-ID: <538298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538298
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream kernel tarballs are deleted: https://lwn.net/Articles/1081015/ and still restoring by now
Many mirrors including currently listed ones are automatically syncing with upstream so they get affected too.

These mirrors are found by searching `inurl:pub/linux/kernel`, `inurl:linux/kernel/v6.x` and https://mirrors.cernet.edu.cn/list/kernel
then filtered out mirrors that has no `/software` tree as there's 3 usages in nixpkgs: https://github.com/search?q=repo%3ANixOS%2Fnixpkgs%20%22mirror%3A%2F%2Fkernel%2Fsoftware%22&type=code

| latest | mirror tree of kernel tarballs |
|--------|--------------------------------|
|6.1.149 |https://mirrors.mit.edu/kernel/linux/kernel/|
|nothing |https://ftp.metu.edu.tr/pub/mirrors/ftp.kernel.org/pub/linux/kernel/|
|5.19.17 |https://ftp.iij.ad.jp/pub/linux/kernel/linux/kernel/|
|6.1.158 |https://mirror.yandex.ru/pub/linux/kernel/|
|6.1.159 |https://mirror.math.princeton.edu/pub/kernel/linux/kernel/|
|5.19.17 |https://ftp.cvut.cz/pub/linux/kernel/|
|5.19.17 |https://bog.iitm.ac.in/kernel/linux/kernel/|
|5.15.210|https://ftp.riken.jp/Linux/kernel.org/linux/kernel/|
|6.19.14 |https://mirrors.hust.edu.cn/kernel.org/linux/kernel/|
|6.19.14 |https://mirrors.ustc.edu.cn/kernel.org/linux/kernel/|
|nothing |https://mirror.nju.edu.cn/kernel.org/linux/kernel/|

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/538298
base-commit: 37ab87d7fe494997e4bfa951536a6715c81c5dc4
