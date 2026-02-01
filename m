From: "mirkolenz" <mirkolenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] llmster: init at 0.0.5-2
Date: Sun, 01 Feb 2026 17:28:34 +0000
Message-ID: <485978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485978
X-GitHub-Login: mirkolenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Initial attempt at packaging the `llmster` headless server introduced as part of [LM Studio v0.4](https://lmstudio.ai/blog/0.4.0).

I'm not entirely happy about the derivation in its current state but was unable to improve it given how llmster is packaged. The tarball that is downloaded by the [official install script](https://lmstudio.ai/install.sh) contains a `.bundle` directory with binary files that need to be patched. Some of them are bun-compiled JS files that don't work after stripping. Also we need to inject CUDA drivers dynamically using the driver runpath hook, but since that uses patchelf under the hood which corrupts said files, this needs to be done manually.

I'm happy for any feedback or suggestions regarding the derivation. Also if someone would like to serve as a co-maintainer just let me know. I'm marking this as draft for now since a test on a real CUDA-capable system still needs to be done, but wanted to gather feedback as early as possible.

Disclosure: I used Claude Code to help me create this derivation.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/485978
base-commit: c7d9098860449a2ad0119a3994aeb734731603bd
