From: "mtul0729" <mtul0729@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] siyuan: 3.8.2 -> 3.8.5
Date: Wed, 23 Sep 2026 12:31:26 +0000
Message-ID: <566176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566176
X-GitHub-Login: mtul0729
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

- Built the Go kernel locally (`nix build .#siyuan.kernel`): applies cleanly and compiles.
- Computed the two FOD hashes locally (`siyuan.kernel.goModules`, `siyuan.pnpmDeps`).
- Evaluated on `x86_64-linux`, `aarch64-linux` and `aarch64-darwin`.
- The Electron client itself is **not** built locally; running `nixpkgs-review` via GHA.

Upstream diff 3.8.2 -> 3.8.5 also moved two toolchain pins in `app/package.json`, so this
follows them in the same commit:

- `packageManager`: `pnpm@11.22.0` -> `pnpm@12.3.4` (nixpkgs `pnpm_12` is exactly 12.3.4).
- `electron` devDependency: `42.9.2` -> `44.4.1`. The package previously used the bare
  `electron` (currently 43); electron 43 is known to break paste in SiYuan, and upstream
  now declares 44.

### gulu workaround dropped

`modPostBuild` used to rewrite `os.Chmod(dest, sourceinfo.Mode())` to `0644` in the vendored
gulu, because files copied out of the read-only Nix store inherited mode 444 and the next
boot failed to overwrite them (`EACCES` -> exit code 26). That is
[siyuan-note/siyuan#19051](https://github.com/siyuan-note/siyuan/issues/19051), now fixed
upstream: gulu gained `CopyWritable` (owner write bit on the dest, plus a retry after
chmod-ing an existing read-only dest) and `kernel/model/appearance.go` switched to it.
The old substitution target no longer exists in gulu, so the `substituteInPlace` would fail
regardless.

Note the fix covers the appearance path only; a few smaller copies (`model/mount.go` guide/av,
`model/appearance_paths_migration.go`) still use plain `Copy` and will still produce 444 files.
That is left to upstream.

### set-pandoc-path.patch regenerated

Upstream extracted `initPandoc()` out of `InitPandoc()`, so the old patch context no longer
applies. Regenerated against v3.8.5.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/566176
base-commit: 2911d334243422b48434c4a97daacfa6a23f0521
