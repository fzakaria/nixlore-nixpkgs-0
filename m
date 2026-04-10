From: "kaynetik" <kaynetik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tfenv: namespace install tree under share/tfenv
Date: Fri, 10 Apr 2026 16:27:30 +0000
Message-ID: <508673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508673
X-GitHub-Login: kaynetik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move the entire upstream layout (`bin/`, `lib/`, `libexec/`, `share/`, `CHANGELOG.md`) into `$out/share/tfenv/` and symlink entry-point binaries into `$out/bin/`.
This prevents profile-level collisions (e.g. `$out/lib/helpers.sh`, `$out/share/hashicorp-keys.pgp`) when multiple packages are merged into a single profile.

`CHANGELOG.md` is symlinked into `$out/share/doc/tfenv/` for conventional doc discovery.

Signed-off-by: kaynetik <aleksandar@nesovic.dev>

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/508673
base-commit: c44667e4026e32350233d621c15bb0344f5e79af
