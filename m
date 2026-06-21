From: "HritwikSinghal" <HritwikSinghal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [release-26.05] filebrowser: 2.63.14 -> 2.63.15
Date: Sun, 21 Jun 2026 11:02:38 +0000
Message-ID: <533883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533883
X-GitHub-Login: HritwikSinghal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport of #533743 to `release-26.05`.

The automatic backport failed to cherry-pick cleanly: master's `filebrowser` was refactored to build its frontend with `pnpmBuildHook` (`stdenvNoCC` + `nodejs-slim`, `tag =`), but `pnpmBuildHook` was added to `pkgs/by-name/` only after `release-26.05` was branched, so it does not exist on this branch. I resolved the conflict manually as a **minimal** backport: the branch's existing `buildNpmPackage` + `pnpmConfigHook` frontend builder (and `rev =`) is kept, and only `version`, the `src` hash, and `vendorHash` are updated. The frontend `pnpmDeps` hash is unchanged between 2.63.14 and 2.63.15.

### Things done

- Built on platform(s)
  - [x] x86_64-linux
- [x] `nix-build -A filebrowser` succeeds; `./result/bin/filebrowser version` reports `v2.63.15`.
- [ ] Tested via `nixosTests.filebrowser` (passthru test).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/533883
base-commit: 964eff3baeff6f03ea854bce37da05f026f534b0
