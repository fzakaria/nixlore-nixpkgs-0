From: "TheJonaz" <TheJonaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] moraine: init at 0.2.2
Date: Sat, 25 Jul 2026 21:05:54 +0000
Message-ID: <545756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545756
X-GitHub-Login: TheJonaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds **moraine**, a snapshot backup tool written in Rust — hard-linked snapshots over SSH/rsync, plus an rclone backend for cloud/SFTP/FTP/SMB/WebDAV/S3. It ships the `moraine` CLI and the `moraine-gui` GTK 4 desktop app (`buildFeatures = [ "gui" ]`); `wrapGAppsHook4` puts `rsync`/`openssh`/`rclone` on the runtime PATH. Homepage: https://moraine.thern.io — source: https://github.com/TheJonaz/moraine-backup (MIT).

Also adds `thejonaz` (the upstream author) to the maintainer list.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests]
  - [ ] [Package tests] at `passthru.tests`
  - [ ] Tests in [lib/tests] or [pkgs/test]
- [ ] Ran `nixpkgs-review` on this PR.
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
  - The derivation builds and both binaries are wrapped correctly; I did not run them from the `result` in the (sandboxed) build environment used here. The same v0.2.2 code runs fine from a native build.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs (by-name layout, maintainer added).
- [x] Follows the [automation/AI policy].

### Automation/AI disclosure
Prepared with **Claude Code (Claude Opus 4.8)** — disclosed via `Assisted-by:` trailers on both commits. The `src`/`cargoHash` were computed and the derivation was **built and verified locally** (via nix); the packaging was reviewed for correctness. The maintainer is the upstream author (@TheJonaz), who is accountable for the submission and will answer review questions directly.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/545756
base-commit: b24b67fec5c0e1a26a7e46fe5cde4724f2496070
