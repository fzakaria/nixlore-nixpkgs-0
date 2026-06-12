From: "Federicorao" <Federicorao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/systemd-boot: defer boot file garbage collection
Date: Fri, 12 Jun 2026 10:43:01 +0000
Message-ID: <531008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531008
X-GitHub-Login: Federicorao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Mitigates #418157.

`systemd-boot-builder.py` currently garbage-collects stale NixOS kernels, initrds, and boot entries before writing the new boot files. If writing or fsyncing a new file fails partway through the update, the old boot files may already be gone, which matches the corruption pattern described in the issue.

This moves garbage collection until after `write_boot_files()` and `write_loader_conf()` have completed, while still keeping GC before extra files are re-populated so `extraEntries` are not removed again.

This does not diagnose the underlying block-device `EIO`, but it should make that failure mode less destructive.

## Things done

- [x] Tested the change locally
- [ ] Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S before and after`)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits CONTRIBUTING.md

Local checks run without Nix installed on this machine:

- `git diff --check`
- Static call-order check: `write_boot_files` -> `write_loader_conf` -> `garbage_collect` -> `remove_extra_files`
- `uv run --python 3.12 python -c "ast.parse(...)"` on `systemd-boot-builder.py`

Written by an agent for Federicorao (GPT-5).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/531008
base-commit: 7715f378b14b270032988abde91e57fe752c64fe
