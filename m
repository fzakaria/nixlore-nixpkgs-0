From: "uwu-420" <uwu-420@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] [26.05] docker-compose: 5.1.4 -> 5.4.0
Date: Tue, 04 Aug 2026 20:19:43 +0000
Message-ID: <549277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549277
X-GitHub-Login: uwu-420
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backports #534661, #537860, #539276, and #548861.

Compose 5.1.4 directly depends on [`moby/go-archive` 0.2.0](https://github.com/docker/compose/blob/v5.1.4/go.mod#L32). Its container-to-host `docker compose cp` path calls [`CopyTo`](https://github.com/docker/compose/blob/v5.1.4/pkg/compose/cp.go#L321), which calls the affected [`Untar`](https://github.com/moby/go-archive/blob/v0.2.0/copy.go#L418-L437) helper. `moby/go-archive` 0.3.0 [fixes CVE-2026-17106](https://github.com/moby/go-archive/releases/tag/v0.3.0). Compose 5.4.0 [resolves version 0.3.2](https://github.com/docker/compose/blob/v5.4.0/go.mod#L32), including the follow-up [0.3.1](https://github.com/moby/go-archive/releases/tag/v0.3.1) and [0.3.2](https://github.com/moby/go-archive/releases/tag/v0.3.2) extraction regression fixes.

This update also adopts Compose [5.2.0](https://github.com/docker/compose/releases/tag/v5.2.0)'s new reconciliation algorithm and [5.4.0](https://github.com/docker/compose/releases/tag/v5.4.0)'s volume and network reconciliation changes. [5.3.0](https://github.com/docker/compose/releases/tag/v5.3.0) adds native init-container support, while [5.3.1](https://github.com/docker/compose/releases/tag/v5.3.1) contains dependency and internal updates.

On aarch64-linux, `docker-compose`, `docker`, `docker-client`, `copacetic`, `arion`, and `devcontainer` built in `nixpkgs-review`. Standalone and Docker CLI plugin version checks reported 5.4.0. Compose config validation and a NixOS VM smoke test covering `up -d`, a repeated `up -d`, service availability, and teardown passed.

Assisted-by: OpenAI Codex (GPT-5)

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/549277
base-commit: 9862fd5ca8811fb1fd8817f944768287b314de61
