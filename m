From: "jorritvanderheide" <jorritvanderheide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/filebrowser: harden systemd unit
Date: Tue, 27 Oct 2026 08:35:28 +0000
Message-ID: <579583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579583
X-GitHub-Login: jorritvanderheide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `filebrowser` unit left the whole system writable and had no syscall filter. It only writes to `settings.root` and its database's directory (besides its state and cache directories), so the unit now mounts the rest read-only with `ProtectSystem = "strict"` and binds those two.

The one non-obvious choice is `ProtectHome = "tmpfs"` rather than `true`. Serving files from a home directory is common, and with `true`, `/home` becomes an inaccessible mode-000 directory. A non-root user can't get through it, even to a writable path below, so the unit fails at `CHDIR` (I hit exactly that in testing). With `"tmpfs"` and `BindPaths`, a `root` under `/home` stays reachable through an empty `/home`, and every other home directory is hidden.

The rest is the usual set: no capabilities, private `/tmp`, `ProtectProc = "invisible"` and `ProcSubset = "pid"`, and `@system-service` syscalls minus `@privileged` and `@resources`. `systemd-analyze security --offline`: 6.0 MEDIUM before, 1.3 OK after.

`nixosTests.filebrowser` only loaded the front page. It now logs in, uploads a file and reads it back through the API, for the default `root` and for one under `/home`, and checks that the service's `/home` holds nothing but that root.

A release note under incompatibilities, like bazarr's, shows how to add `BindPaths` for symlink targets outside `root`.

I wrote the change and the tests with Claude Code (Claude Opus 5.5), and the commit's `Assisted-by:` trailer discloses it. I reviewed it myself, per the automation/AI policy.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests]: `nixosTests.filebrowser`, extended as above.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [x] Module update: when the change is significant.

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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/579583
base-commit: 5c74423720793ceee7e61dde957d698483ff1e63
