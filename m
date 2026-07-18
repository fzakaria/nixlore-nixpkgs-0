From: "HritwikSinghal" <HritwikSinghal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [release-26.05] filebrowser: 2.63.15 -> 2.63.18 [CVE]
Date: Sat, 18 Jul 2026 20:29:24 +0000
Message-ID: <543313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543313
X-GitHub-Login: HritwikSinghal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport of #536496 to `release-26.05`. This is a security update -- see below.

The automatic backport failed to cherry-pick cleanly: master's `filebrowser` was refactored to build its frontend with `pnpmBuildHook` (`stdenvNoCC` + `nodejs-slim`, `tag =`), but `pnpmBuildHook` was added to `pkgs/by-name/` only after `release-26.05` was branched, so it does not exist on this branch. I resolved the conflict manually as a **minimal** backport (same approach as #533883): the branch's existing `buildNpmPackage` + `pnpmConfigHook` frontend builder (and `rev =`) is kept, and only `version`, the `src` hash, and `vendorHash` are updated. The frontend `pnpmDeps` hash is unchanged between 2.63.15 and 2.63.18.

### Security fixes

2.63.17 fixes the following vulnerabilities:

| Advisory | CVE | Severity | Summary |
| -------- | --- | -------- | ------- |
| [GHSA-7rc3-g7h6-22m7](https://github.com/filebrowser/filebrowser/security/advisories/GHSA-7rc3-g7h6-22m7) | CVE-2026-62685 | high | Colliding username normalization gives two users the same home directory |
| [GHSA-83xp-526h-j3ww](https://github.com/filebrowser/filebrowser/security/advisories/GHSA-83xp-526h-j3ww) | CVE-2026-62843 | medium | Archive builder turns backslash filenames into path traversal (zip-slip) |
| [GHSA-pp88-jhwj-5qh5](https://github.com/filebrowser/filebrowser/security/advisories/GHSA-pp88-jhwj-5qh5) | CVE-2026-62683 | low | Trailing-slash delete leaves a stale public share behind |
| [GHSA-833g-cqhp-h72j](https://github.com/filebrowser/filebrowser/security/advisories/GHSA-833g-cqhp-h72j) | CVE-2026-62684 | low | Share API exposes the password hash and bypass token |

It also ships a hardening warning about broad default scopes for self-signup users (GHSA-6759-996p-gpj6, docs/CLI warning only).

2.63.16 additionally fixes dangling-symlink, write and delete scope bugs, and makes following external symlinks an explicit opt-in (`followExternalSymlinks`).

Changelogs: [2.63.16](https://github.com/filebrowser/filebrowser/releases/tag/v2.63.16), [2.63.17](https://github.com/filebrowser/filebrowser/releases/tag/v2.63.17), [2.63.18](https://github.com/filebrowser/filebrowser/releases/tag/v2.63.18)

### Things done

- Built on platform(s)
  - [x] x86_64-linux
- [x] `nix-build -A filebrowser` succeeds; `./result/bin/filebrowser version` reports `v2.63.18`.
- [ ] Tested via `nixosTests.filebrowser` (passthru test).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/543313
base-commit: 01b8588d2c0394131b26c42dd45da8668f7878d1
