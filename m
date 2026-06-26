From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.hypothesis: Fix CI=1 leaking into nix-shell invocations.
Date: Fri, 26 Jun 2026 21:26:09 +0000
Message-ID: <535822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535822
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unitl now, when a nix-shell included `hyphothesis` `CI=1` was accidentally set, causing weird behaviour in other Python packages, such as in `tqdm_loggable`, which disables interactive progress bars in that case:

https://github.com/tradingstrategy-ai/tqdm-loggable/blob/5083a123a4df17b6cb3cf3a80c0206c39eb5ec0b/tqdm_loggable/utils.py#L93-L102

The `CI=1` seems to be relevant only for running tests, so remove the `setupHook` and move it to `preCheck`.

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

CC @fliegendewurst from:

* https://github.com/benaco/nixpkgs/commit/55cb5e1e0641a1d6e2e10e78eda83e7ed86e8f22#diff-2781425906b39d8a3a7fd94636e2d8953468e7c924579dbd3e702a2022216bebR2
* https://github.com/NixOS/nixpkgs/issues/393637

---
GitHub: https://github.com/NixOS/nixpkgs/pull/535822
base-commit: 0febbcb657f774dda50d2269732f6ec85466384f
