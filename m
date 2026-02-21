From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] xla: add aarch64-darwin support
Date: Sat, 21 Feb 2026 16:33:51 +0000
Message-ID: <492814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492814
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

- **bazel_7**: Fix `enableNixHacks` patch to check for `BUILD`/`BUILD.bazel`/`WORKSPACE`/`WORKSPACE.bazel` before treating cached repos as up-to-date. The previous unconditional skip caused darwin builds to fail because empty dirs created by module extensions were returned before repository rules could run.
- **xla**: Add aarch64-darwin (Apple Silicon) support:
  - Add `cctools.libtool` for darwin toolchain detection
  - Set macOS deployment target (`-mmacosx-version-min=11.0`) via `--copt`/`--host_copt`/`--linkopt`/`--host_linkopt` to fix `futimens` availability errors in LLVM host tool builds
  - Add per-platform `fetchAttrs.sha256` (preserves existing x86_64-linux hash)
  - Remove `badPlatforms` since darwin now builds successfully

Fixes https://github.com/NixOS/nixpkgs/issues/390395

---
GitHub: https://github.com/NixOS/nixpkgs/pull/492814
base-commit: 099be255af53b2f07514a35c9677969c652e5aad
