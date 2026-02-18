From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] fortify-headers: 1.1 -> 3.0.1
Date: Wed, 18 Feb 2026 01:16:56 +0000
Message-ID: <491567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491567
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- switch `src` from tracking Alpine to tracking GitHub.
- rebase nixpkgs' patches and bump src to 3.0.1.

validated by `nix-build -A pkgsMusl.stdenv -A pkgsMusl.clangStdenv`, as `fortify-headers` is only used for musl.

---

the most recognized upstream for `fortify-headers` is <git://git.2f30.org/fortify-headers> (see `meta.homepage`, e.g.), but as per the previous source comment this upstream isn't accessible over http.

<https://github.com/jvoisin/fortify-headers> is a reasonable alternative: it's what [Chimera](https://github.com/chimera-linux/cports/blob/183ea38c47a0a74f78336164d975e652f622c6e5/main/fortify-headers/template.py#L11) sources, and jvoisin is a regular committer to the `git.2f30.org` repo. moreover, Alpine Linux is stuck at version 1.1, released in 2019. moving away from Alpine (much as i appreciate their work), allows us to take updates more timely.

commit 1 cherry-pick's Alpine's own patches, so that the `fortify-headers` built before and after the first patch is bit-for-bit identical. Alpine's patches have been upstreamed, so they go away in the second patch by bumping 1.1 -> 3.0.1.

## Things done

- Built on platform:
  - [x] x86_64-linux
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
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/491567
base-commit: cdb47d5b884388c1c2bbcbb19d28e7253c358de7
