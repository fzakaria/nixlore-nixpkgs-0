From: "koxu1996" <koxu1996@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] foundationdb: support aarch64-darwin
Date: Tue, 14 Jul 2026 13:27:17 +0000
Message-ID: <541795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541795
X-GitHub-Login: koxu1996
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

FoundationDB was Linux-only in nixpkgs. This makes it build and run on aarch64-darwin. All changes are gated to Darwin, so other platforms' derivations are byte-for-byte unchanged (verified: the x86_64-linux `.drv` is identical to master).

FoundationDB needs `mono` to compile and run its C# actor compiler for every C++ component (client included). `mono` was itself broken on aarch64-darwin by the ld64 hardening SIGTRAP, but that is now fixed on master (#536365, via staging-next #541843), so no mono change is needed here.

> ~~This PR also includes a `mono: fix build on aarch64-darwin` commit (link with `lld`), because `mono` is a hard build dependency of FoundationDB and was broken on aarch64-darwin.~~ Superseded by #536365 - the mono commit has been **dropped**; unpatched `mono` now builds on master.

### Darwin adjustments

- archive LTO objects with `llvm-ar` / `llvm-ranlib` (Linux uses gold + gcc-ar)
- drop `-DUSE_LD=GOLD` on Darwin (gold / `--disable-new-dtags` are ELF-only)
- point OpenSSL at `.dylib` instead of `.so`
- define `FMT_CONSTEVAL` empty: the vendored fmt 8.1.1 fails its consteval format-string checks under the non-Apple LLVM clang used here
- `separateDebugInfo` is Linux/ELF only
- ~~link with `lld` via `env.NIX_CFLAGS_LINK = "-fuse-ld=lld"`: the default cctools `ld` SIGTRAPs on FDB's large LTO links~~ **removed** - after #536365 disabled ld64 hardening on master, FDB links cleanly with the default ld64 (`libfdb_c.dylib` and all executables, no SIGTRAP)

`fdbserver`, `fdbcli`, `fdbbackup`, `fdbmonitor`, `libfdb_c.dylib` and the Java/C/Python bindings all build; the binaries run (`fdbserver --version` reports `7.3.68`). Verified with a clean sandboxed `nix build` producing all four outputs (`out`, `dev`, `lib`, `pythonsrc`) against current master.

## Things done

- Built on `aarch64-darwin` via a sandboxed `nix build` (all four outputs), no `lld` override, unpatched `mono`
- Ran the resulting `fdbserver` / `fdbcli` binaries
- Confirmed the x86_64-linux `.drv` is byte-for-byte identical to master (no rebuild)

## History

This PR originally targeted a master that predated the central ld64 hardening fix, so it carried two temporary `lld` workarounds:

- ~~a `mono: fix build on aarch64-darwin` commit~~
- ~~`foundationdb`: `env.NIX_CFLAGS_LINK = "-fuse-ld=lld"`~~

Both are now removed since #536365 landed on master, leaving a single foundationdb-only commit.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/541795
base-commit: 48199e04590301db3a47603919037df65c828797
