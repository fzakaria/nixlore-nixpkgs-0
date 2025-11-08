From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ossec-agent,ossec-server: drop
Date: Sat, 08 Nov 2025 15:49:04 +0000
Message-ID: <459791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459791
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package build is broken on linux since #270218 from 2023:

- [ossec-agent.x86_64-linux](https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.ossec-agent.x86_64-linux)
- [ossec-agent.aarch64-linux](https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.ossec-agent.aarch64-linux)

- [ossec-server.x86_64-linux](https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.ossec-server.x86_64-linux)
- [ossec-server.aarch64-linux](https://hydra.nixos.org/job/nixpkgs/nixpkgs-25.05-darwin/ossec-server.x86_64-darwin/all)

Hoewer, it looks like it's building on darwin:
- [nixpkgs-25.05-darwin/ossec-server.x86_64-darwin](https://hydra.nixos.org/job/nixpkgs/nixpkgs-25.05-darwin/ossec-server.x86_64-darwin/all)
- [nixpkgs-25.05-darwin/ossec-server.aarch64-darwin](https://hydra.nixos.org/job/nixpkgs/nixpkgs-25.05-darwin/ossec-server.aarch64-darwin/all)

Proposing to drop it anyway since noone cared to bump it to the current state which also contains security related improvements: https://github.com/ossec/ossec-hids/compare/c8a36b0af3d4ee5252855b90236407cbfb996eb2...3.8.0

ZHF: #457852

#459759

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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/459791
base-commit: 9551d9c8ac38ff0e25bcf81fef965e8017bf4fff
