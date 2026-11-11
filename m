From: "luochen1990" <luochen1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linyaps: drop tmpfiles rule that expands to a read-only store path
Date: Wed, 11 Nov 2026 16:20:37 +0000
Message-ID: <586795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586795
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds `drop-tmpfiles-hook-dir.patch` (removing the last two lines of the
installed `linglong.conf`) next to `package.nix`.

`misc/lib/tmpfiles.d/linglong.conf` ends with a rule that pre-creates the
install-hooks directory:

```
# Create a directory to place the hook script
d @CMAKE_INSTALL_FULL_SYSCONFDIR@/linglong/config.d 0755 root root - -
```

With our packaging (`SYSCONFDIR = $out/etc`), this expands to a path under the
read-only store, so `systemd-tmpfiles` fails on every boot / switch:

```
Failed to open path "/nix/store/...-linyaps-1.14.3/etc/linglong"
```

The rule has never been functional in the nixpkgs packaging:

- Nothing in the package creates that directory at runtime, and nothing can
  rely on it existing: the only would-be consumer, `hooks.cpp`
  (`parseInstallHooks`), reads `LINGLONG_INSTALL_HOOKS_DIR`, which is baked in
  at build time as the same `$out/etc/linglong/config.d` store path — a
  directory this rule cannot create (read-only) and never has.
- When the directory is missing, the hooks iterator soft-fails
  (`std::filesystem::directory_iterator` with `std::error_code`), so dropping
  the rule changes nothing functionally.
- Retargeting the rule to `/etc` instead of deleting it does not help either:
  `hooks.cpp` still reads the compile-time store path, so an `/etc`-side
  directory would have no reader. (Retargeting the compiled-in path as well
  would light up a hooks mechanism that nothing in the nixpkgs packaging
  populates — out of scope for fixing the boot error.)

Not sent upstream: on FHS distributions the rule legitimately pre-creates
`/etc/linglong/config.d` (it is the only creator — the project itself installs
nothing there), and upstream has stated they have no NixOS support plans
(linyaps#1070; linyaps#1177 was closed pointing to distro packaging), so this
is a distro-packaging fix.

Tested: this patch has been in use on a NixOS desktop (install/uninstall of
linglong apps) since early October, with the boot-time error gone and no
functional regressions observed.


## Things done

- [x] Fits [CONTRIBUTING.md] and the packaging READMEs.
- [x] Follows the [automation/AI policy] — disclosure: this PR (analysis, patch, and description) was prepared with assistance from an AI coding agent (OpenCode / ZhipuAI GLM-5.3), reviewed and submitted by the human contributor named in the commit; the commit message on the branch lacks the `Assisted-by:` trailer and will be amended in a follow-up push.
- Built on platform:
  - [x] x86_64-linux (the packaged `linyaps` with this patch applied has been built and is running on the submitter's NixOS machine since early October)
  - [ ] aarch64-linux (not tested)
- [x] Tested basic functionality of the package (`linyaps install`/`uninstall` of apps, boot without the tmpfiles error).

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy

---
GitHub: https://github.com/NixOS/nixpkgs/pull/586795
base-commit: 63d406c44425b338e3816578406d9c9240979c1a
