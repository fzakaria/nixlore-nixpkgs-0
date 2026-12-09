From: "no-mood" <no-mood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] herdr: add python3 to PATH for agent integration hooks
Date: Wed, 09 Dec 2026 15:10:38 +0000
Message-ID: <599873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599873
X-GitHub-Login: no-mood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a `withPython ? true` argument, as is common practice, since herdr needs Python for the integration scripts that register agent sessions (Claude Code, Codex, Copilot, Cursor and others), so that herdr can resume them when its server restarts.

This probably went unnoticed because having Python installed system-wide hides the problem: the hooks look for `python3` in PATH and silently exit when it's missing. Since it's a runtime dependency, I think it's still correct to add it. Also, some people don't want Python installed outside of dev shells, and this saves them from wrapping herdr themselves with `symlinkJoin` and `wrapProgram`, like I did.

As for how, I'll go through my reasoning so you can correct me if I'm wrong: a dependency like this can be added at build time or at runtime, and here it's needed at runtime. At runtime there are two ways:

1. Patch the call to use the Python store path. As far as I know this is the conventional approach (#580423 did the same for `notify-send` in this package), but it wouldn't work here: the hook scripts are embedded in the binary and `herdr integration install` writes them into the user's home, and herdr doesn't rewrite them when the package is updated. The store path would break silently after an update and a garbage collection.
2. Wrap the program to add Python to PATH, which is inherited by the agents running in herdr's panes and by their hooks. This is what I did, using `--suffix` so that a Python already in PATH takes precedence. As a side effect, Python is also available to everything else running inside herdr, like the user's shell, since the hooks run like any other process in the pane.

Note: if herdr is already running, its server has to be restarted for this to take effect.

Upstream issue: https://github.com/herdrdev/herdr/issues/5348

cc @agilesteel @faukah @kevinpita @sun617

AI disclosure: Claude Code (Claude Opus 5.5) was used for the code change (see the `Assisted-by` trailer) and to translate this description from my native language.

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/599873
base-commit: ce487a6f64b7c10bef6465f504eae6792891c2df
