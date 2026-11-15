From: "zah" <zah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos-rebuild-ng: use a per-run temp root in test_tmpdir
Date: Sun, 15 Nov 2026 23:33:22 +0000
Message-ID: <588801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588801
X-GitHub-Login: zah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`test_make_tmpdir` uses the fixed paths `/tmp/not-too-long` and `/tmp/longggg…` and never removes them. On a builder without a sandbox, such as Darwin with `sandbox = false`, `/tmp` is shared by every build user. The directory then stays owned by whichever `nixbld` user created it first (mode 0755), and the test fails for every other build user. On `nixos-26.05` the failure is `tempfile` silently skipping the unwritable `TMPDIR` and picking a different directory. With the newer fixture on `master`, it is a `PermissionError` when the temporary directory is created inside it. This is the failure reported in #539644. #540017 changed how the fixture sets the temp dir, but not the shared path.

The fix creates both roots under a `TemporaryDirectory` that belongs to the test run. They are unique, owned by the running user and removed afterwards. The short root is that directory itself (`/tmp/nr-XXXXXXXX`), because nesting it any deeper would exceed `MAX_TMPDIR_LENGTH`. The long root is a child of it. The assertions are unchanged.

## Things done

- `nixos-rebuild-ng` built and all 85 tests passed at this commit on x86_64-linux (sandboxed) and on aarch64-darwin (`sandbox = false`, Nix 2.34). The test no longer leaves anything behind in `/tmp`.
- The same change on `nixos-26.05` (`b25309931cfda5f0b8805f462a29897eeae50168`, whose fixture predates #540017) passed 61/61 on an aarch64-darwin builder (`sandbox = false`) where `/tmp/not-too-long` existed and was owned by a different build user. The unchanged test fails on that builder whenever the build runs as any other `nixbld` user.
- Please backport to `release-26.05`, which has the same fixed path.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/588801
base-commit: c71b3e3897a487796618f74c7d9bef46189fa681
