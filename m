From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] amp-acp: init at 0.13.0
Date: Sat, 07 Nov 2026 14:02:20 +0000
Message-ID: <584499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584499
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds `amp-acp` 0.13.0, the [Agent Client Protocol](https://agentclientprotocol.com) adapter for Amp (`amp-cli`). With it, ACP clients like Zed or Berd (#580616) can run Amp.

- It runs `amp` from `amp-cli` (`AMP_CLI_PATH`, set with `--set-default` so users can still point it elsewhere). Upstream's npm dependency `@ampcode/sdk` pulls `@ampcode/cli`, which ships prebuilt Amp binaries; I don't run its install script and remove those packages, as `codex-acp` does with its bundled codex.
- `@ampcode/sdk` is under the Amp Commercial License and bundled into the program, so the license is `asl20` plus `unfree`. `amp-cli` is unfree too.
- The check phase runs upstream's tests (`bun test src/`, 237 pass). 0.12.0 needed one test skipped because it failed on a busy build machine; 0.13.0 has my fix for it (tao12345666333/amp-acp#105), so nothing is skipped anymore.

Besides the build I ran it from an ACP client: `initialize` and `session/new` work. With 0.12.0 and a logged-in Amp I also ran a chat end to end.

I tested it on x86_64-linux; on aarch64-linux and aarch64-darwin it's built with its test suite, but I didn't run it there.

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
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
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

*Prepared with Claude Code (claude-opus-5-5, claude-fable-5-2); the commit carries an `Assisted-by:` trailer.*

---
GitHub: https://github.com/NixOS/nixpkgs/pull/584499
base-commit: bfc8465405fc3cc98ace0d281062130dc47594f5
