From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cloudflare-warp: reuse darwin src to fix updateScript
Date: Fri, 27 Feb 2026 05:26:02 +0000
Message-ID: <494597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494597
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current updater seems to have stopped updating to `2026.1.150.0`.

https://nixpkgs-update-logs.nix-community.org/cloudflare-warp/2026-01-24.log
https://nixpkgs-update-logs.nix-community.org/cloudflare-warp/2026-01-31.log
https://nixpkgs-update-logs.nix-community.org/cloudflare-warp/2026-02-07.log
https://nixpkgs-update-logs.nix-community.org/cloudflare-warp/2026-02-15.log
https://nixpkgs-update-logs.nix-community.org/cloudflare-warp/2026-02-22.log
```
Going to be running update for following packages:
 - cloudflare-warp-2025.10.186.0

Press Enter key to continue...
Running update for:
Enqueuing group of 1 packages
 - cloudflare-warp-2025.10.186.0: UPDATING ...
 - cloudflare-warp-2025.10.186.0: ERROR

--- SHOWING ERROR LOG FOR cloudflare-warp-2025.10.186.0 ----------------------

update-source-version: error: Couldn't locate old source hash 'sha256-nnoOXPSpOJRyNdCC0/YAoBK8SwB+++qVwgZplrjNi2U=' (or it appeared more than once) in '/var/cache/nixpkgs-update/worker/worktree/cloudflare-warp/pkgs/by-name/cl/cloudflare-warp/package.nix'!
```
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
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage]. # No rebuilds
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

cc: @marcusramberg, @ap-1

---
GitHub: https://github.com/NixOS/nixpkgs/pull/494597
base-commit: 8576f11691bee97edb937c9f96702d950f8a8835
