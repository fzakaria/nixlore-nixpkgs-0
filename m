From: "ak2k" <ak2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] litestream: 0.3.14 -> 0.5.10
Date: Tue, 17 Mar 2026 02:41:03 +0000
Message-ID: <500605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500605
X-GitHub-Login: ak2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Major version update. Notable changes since 0.3.x:

- Built-in S3 distributed leasing via conditional writes
- LTX-based transaction log format replacing WAL streaming
- VFS write mode for tighter SQLite integration
- IPC control, continuous restore, NATS/WebDAV replicas
- Server-side encryption (SSE-C, SSE-KMS)

The deprecated `replicas` config key is still accepted, so existing NixOS module configurations continue to work.

Drop `fix-cve-2024-41254.patch` (included upstream via `HostKey` field on `ReplicaClient`).

### NixOS VM test fix

Litestream 0.5.x writes to the database (`_litestream_seq` table), requiring group-write access. The test already places litestream in the grafana group, but grafana's defaults (`UMask = "0027"`, home mode 0700) prevented writes. Fix: tmpfiles with setgid, UMask override, ExecStartPre for DB pre-creation and chmod.

`after = [ "sshd.service" ]` prevents a race where litestream connects to SFTP before sshd is ready, corrupting the replica with zero-byte files. `auto-recover = true` heals any remaining LTX corruption from heavy concurrent writes.

Test now uses `litestream sync -wait` (IPC socket) to ensure replication completes before verifying backup content via `restore -o` + `sqlite3 .dump`, then simulates disaster recovery with both services restarted.

Supersedes #452750.

Release notes: https://github.com/benbjohnson/litestream/releases

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests] — VM test passes on aarch64-linux
  - [x] [Package tests] at `passthru.tests` — evaluates
  - [ ] Tests in [lib/tests] or [pkgs/test]
- [x] Ran `nixpkgs-review` on this PR
- [x] Tested basic functionality of all binary files (`litestream version` → `0.5.10`)
- [x] Fits [CONTRIBUTING.md]

nixpkgs-review (aarch64-linux)
```
2 packages updated:
litestream (0.3.13 → 0.5.9) nixpkgs-manual

2 packages built:
litestream nixpkgs-manual
```
NixOS VM test (aarch64-linux)
```
(finished: subtest: Verify litestream replicates changes, in 159.42s)
(finished: subtest: Simulate disaster recovery, in 526.90s)
test script finished in 1377.01s
```
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/500605
base-commit: be3817dbb41e7d5e36c1af59f51b0721dff80941
