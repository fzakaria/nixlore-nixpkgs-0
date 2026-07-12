From: "Naxdy" <Naxdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] oh-my-pi: init at 17.1.5
Date: Sun, 12 Jul 2026 12:55:36 +0000
Message-ID: <541035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541035
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds the [oh-my-pi](https://github.com/can1357/oh-my-pi) coding harness to nixpkgs. Compared to #540856 , this PR actually builds it from source. However, the build requires `napi` v3, which is not yet merged (see #484061), but has been integrated in this branch (hence the draft).

~~Once `napi` is merged, I'll remove those commits from here and undraft the PR, so the only "review relevant" commit is the one adding `oh-my-pi`.~~ This is now done, though note that 17.1.6 onward starts using `bazel` in its build system, so updates are currently blocked by https://github.com/NixOS/nixpkgs/pull/541610 (or a different future bump PR).

It's also worth noting that oh-my-pi supports AI agents controlling actual browsers (both rendered and headless) using puppeteer. By default, it downloads a Chrome build, which fails to run under NixOS due to not being able to find certain shared libraries. To use this feature, I've added the `withPuppeteer` arg, though this is `false` by default to avoid having to pull in an entire web browser for a coding agent, which might end up not being used.

I've been using oh-my-pi using this branch for a solid couple weeks now, and all the features I used work without issue (save for the puppeteer workaround above).

Supercedes #540856

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/541035
base-commit: 818edbf5865fc34ace892ea72b2abeed4d2fc2fa
