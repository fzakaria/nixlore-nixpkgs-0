From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] iperf2: 2.2.1 -> 2.2.2
Date: Mon, 30 Nov 2026 04:52:06 +0000
Message-ID: <595379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595379
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bump iperf2 to 2.2.2 (released 2026-11-11).

**Includes a security fix.** From the release notes: on a `--permit-key` server, a client whose header was missing or malformed skipped the key check and the per-client thread cap, and could run a full test. This is worth backporting to the stable branches.

Also notable: 2.2.2 ships `--dual-transport` (TCP on N plus UDP on N+1) and fixes a `_FORTIFY_SOURCE=3` abort in the (l4s) connection report.

Follow-up commits:
- `iperf2: add versionCheckHook`
- `iperf2: fix homepage`: points at the `iperf2` SourceForge project, where `src` comes from
- `iperf2: apply upstream fix for permit-key reload`: backports upstream [af46d879](https://sourceforge.net/p/iperf2/code/ci/af46d8790d8f688958f9d041a6a34bee756b4e9e/) (source files only). After SIGHUP, `--permit-key-file` was reloaded only after the next client, which was still checked against the old keys, so a revoked key worked once more. Drop it when bumping past 2.2.2. Its regression test is the "keys rotate on reload" subtest of `nixosTests.iperf2` in the follow-up module PR (#595380); that subtest fails without this patch.

## Testing

- [x] `nix-build -A iperf2` (x86_64-linux), including the version check
- [x] `nix-build -A iperf2.tests.cross-aarch64`
- [x] Loopback smoke test: `iperf2 -s --dual-transport`, TCP client on 15001 and UDP client on 15002 both succeed
- [x] `ci/nixpkgs-vet.sh` validates; treefmt reports 0 changed files
- Upstream `make check` was tried in the sandbox (after `patchShebangs t`): 29 pass, 15 skip, 5 fail (one needs python, the rest are timing-sensitive reverse/full-duplex tests). `doCheck` is left off.

## Things done

- [x] Tested compilation of all packages that depend on this change
- [x] Tested basic functionality of all binary files
- [x] Fits CONTRIBUTING.md

cc @r-burns @rosscarter154, thanks for reviewing the last iperf2 update. A `services.iperf2` module follows in #595380.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/595379
base-commit: 5d7fbdfef0ba8bea4535c26e8705bf7f44770498
