From: "krokosik" <krokosik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] split-pro: init at 2.2.0; nixos/split-pro: init module
Date: Sun, 29 Nov 2026 12:00:30 +0000
Message-ID: <595003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595003
X-GitHub-Login: krokosik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SplitPro is a self-hosted, open source alternative to Splitwise. It makes it easy to share expenses with friends, with several quality of life features on top. Examples include group simplifications, currency conversions or banking integration.

https://github.com/oss-apps/split-pro

I guess I should also add that I am an upstream maintainer and personally use the flake provided module in my NixOS setup.

As the project was so far primarily designed for Docker deployments, the app is configurable with env vars only. I wanted to avoid the risk of configuration drift, which made me add the `env-table.nix` file for a coherent mapping of said settings. That table allows me to run CI checks in my own repo, generate options and easily add file variants for secrets injected into systemd credentials.

As Next.js is infamously not well suited for self-hosted deployment, I relied on Claude Opus 5.5 to adjust my build configuration. Due to the `next build` command generating random keys and build IDs, the `normalize-next.cjs` script was added. 

I also used the model to write VM tests that match my current deployment stack and verified they work as expected. They can be run with `nix build -f . nixosTests.split-pro`


## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [x] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/595003
base-commit: 1562101ce4220fb5d0cdc3911f7c8d3d4016e3d0
