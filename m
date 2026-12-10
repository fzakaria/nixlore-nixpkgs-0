From: "mikatammi" <mikatammi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] agentcore-cli: init at 1.7.0
Date: Thu, 10 Dec 2026 23:35:42 +0000
Message-ID: <600555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600555
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds the [AgentCore CLI](https://github.com/aws/agentcore-cli) for building and deploying Amazon Bedrock AgentCore agents. Upstream builds with bun, so the dependencies are fetched the same way as in `opencode` (#589032); this can switch to the shared bun fetcher once #376299 lands.

AI disclosure: Claude Code (Claude Opus 5.5) was used in the process.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
  - [x] Deploy, invoke, logs and teardown against a real AgentCore account from aarch64-darwin, with the default `nodejs` (24) and with `nodejs_26`.
  - [x] Same account from Linux: `status` and `invoke` on x86_64-linux and aarch64-linux, and the final teardown on x86_64-linux.
  - [x] `bunDeps` re-fetched from scratch on all three platforms, same hash.
  - [x] `passthru.updateScript` run via `maintainers/scripts/update.nix` from 1.6.0 with dummy hashes; result identical to this commit.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/600555
base-commit: 9796ef3c7a28f91274cf2b3c8a57bc8d7d62fd88
