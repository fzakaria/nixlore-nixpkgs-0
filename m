From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/11] contract: fileSecrets
Date: Fri, 02 Oct 2026 15:53:38 +0000
Message-ID: <569488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569488
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds a contract for secrets that a service reads from a file. The consumer states the file permissions it needs and the provider states where the file is. This way, we can have services declare needs we can then handle [in different ways](https://gist.github.com/KiaraGrouwstra/d44171f5f8482f7c480c66686866cd4a#file-usage-nix).

Picks up from #495303 to use the PR suggestions from there.

Follow-up direction at #506343.

For reviewers: separate commits here are intended mostly to preserve authorship; feel free to just review the total diff.

## Contract

The contract is in `lib/contracts/definitions/file-secrets.nix`, available as `lib.contracts.fileSecrets`. It is in `lib`, so that each module system can use it. It has `meta` and an `interface` module. Both sides import `interface` into a submodule type, so that the option names and types stay the same.

- `request` (set by the consumer):
  - `mode` (default `"0400"`)
  - `owner`
  - `group`
- `response` (set by the provider):
  - `path`

(note that fixing secrets is out of scope here: as noted by @lassulus, NixOS's systemd setting probably calls for a [`LoadCredential`-oriented abstraction](https://github.com/KiaraGrouwstra/nixpkgs/compare/NixOS%3Anixpkgs%3Amaster...contract-credentials) that supporting sockets as well as files - this PR just uses file secrets as an sample case to demonstrate the contracts mechanism.)

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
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

Assisted-by: Claude:claude-opus-5-5

https://claude.ai/code/session_01C1cyFmsXJdW4oEaqPAdXBz

---
GitHub: https://github.com/NixOS/nixpkgs/pull/569488
base-commit: cecb0d87287488a3faf670e4da50dc55b6fdd569
