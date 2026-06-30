From: "mortyccp" <mortyccp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nodejs_24: fd tracking warnings ("opened in unmanaged mode twice") on aarch64-darwin due to libcxx 21 change
Date: Tue, 30 Jun 2026 18:57:04 +0000
Message-ID: <536039.c4846977926@nixpkgs.nixlore.dev>
In-Reply-To: <536039@nixpkgs.nixlore.dev>
References: <536039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536039#issuecomment-4846977926
X-GitHub-Login: mortyccp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Root Cause: V8 `std::hash` ODR violation

### The Bug

The `trackUnmanagedFds` warning is caused by an **ODR violation in V8's `hashing.h`**, not an LLVM/libc++ ABI bug. V8 injects a `std::hash<T>` specialization for any type `T` hashable via `v8::base::hash<T>` — including `int`. This overrides libc++'s identity `std::hash<int>` with V8's Thomas Wang scramble, but only in V8 internal translation units (which include `hashing.h`). Node's own TUs don't include `hashing.h` and get the identity hash. Both compile the same COMDAT hash-table symbols with different hash function bodies. The linker picks one copy per symbol, causing insert and erase to disagree on the hash of the same value.

Node's `trackUnmanagedFds` feature uses `std::unordered_set<int>` to track file descriptors. Due to the ODR violation, `insert(fd)` stores the entry under the scrambled hash, but `erase(fd)` looks it up under the identity hash — so `erase()` can't find the entry and emits the spurious "File descriptor N closed but not opened in unmanaged mode" warning.

### Timeline

The bug was **latent** for 7 months, then **triggered** by an LLVM change, then **fixed** in V8:

| Date       | Event                                                                                                                                                                   | Impact                                                                                                                                                                                                                                                        |
| ---------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| 2024-11-26 | V8 commit [`0d102357`](https://github.com/v8/v8/commit/0d102357e550361c9bab644f87c432894889ff39) introduces `std::hash<T>` partial specialization                       | **Latent ODR violation** — masked because libc++ uses explicit specializations for `std::hash<int>`, which always win over partial specializations in template resolution.                                                                                    |
| 2025-06-10 | LLVM PR [#140407](https://github.com/llvm/llvm-project/pull/140407) merges — refactors libc++ `std::hash` from explicit specializations to a SFINAE-based `__hash_impl` | **Trigger** — `std::hash<int>` is now a partial specialization. V8's `std::hash<T>` (also a partial specialization, but more constrained via a `requires` clause) wins template resolution in TUs that include `hashing.h`. The ODR violation becomes active. |
| 2025-06-11 | Chromium discovers test failures (`NetworkInterfaceChangeListenerMojomTraitsTest.OnlineLinks`) after rolling the libc++ change                                          | **Bug reported** — [Chromium bug 424006386](https://issues.chromium.org/issues/424006386). Investigation reveals V8's `std::hash` specialization overrides `std::hash<int>`.                                                                                  |
| 2025-06-24 | V8 commit [`65ce14d8`](https://github.com/v8/v8/commit/65ce14d8731e929584344a0d65d6efd2296fa797) removes the `std::hash<T>` partial specialization                      | **Fixed** — V8's internal code now uses `base::hash<T>` explicitly. The libc++ roll (#140407) proceeds forward successfully.                                                                                                                                  |

**Why the bug only manifests with LLVM 21+**: Before #140407, libc++ defined `std::hash<int>` as an explicit specialization, which always wins over V8's partial specialization — the ODR violation was latent. After #140407, both are partial specializations, and V8's is more constrained (uses a `requires` clause), so it wins in V8 TUs — the ODR violation becomes active.

### nixpkgs build timeline (Darwin aarch64)

All three Node 24.x releases ship V8 13.6.233.17 with the `std::hash` override. The difference between passing and failing is the LLVM/libc++ version in the nixpkgs stdenv:

| Date       | Node version | Build                                                | Status    | Notes                                                                         |
| ---------- | ------------ | ---------------------------------------------------- | --------- | ----------------------------------------------------------------------------- |
| 2026-04-23 | 24.14.1      | [327049751](https://hydra.nixos.org/build/327049751) | ✅ Passed | LLVM 20 — ODR violation latent (explicit specializations win)                 |
| 2026-06-17 | 24.15.0      | [329352653](https://hydra.nixos.org/build/329352653) | ❌ Failed | LLVM 21 — #140407 triggered the ODR violation; `trackUnmanagedFds` test fails |

### Scope

- **Only Node 24** is affected — the `std::hash` override was introduced in V8 13.x ([`0d102357`](https://github.com/v8/v8/commit/0d102357e550361c9bab644f87c432894889ff39)) and is present in Node 24's V8 13.6.233 ([`hashing.h#L364-L369`](https://github.com/nodejs/node/blob/v24.x/deps/v8/src/base/hashing.h#L364-L369)). Node 22 (V8 12.4) and Node 20 do not have this code. Node 25 (V8 14.1) and Node 26 (V8 14.6) already include the upstream fix ([`65ce14d8`](https://github.com/v8/v8/commit/65ce14d8731e929584344a0d65d6efd2296fa797)) and are not affected.
- **All platforms** have the ODR violation, but the bug only **manifests** on Darwin with LLVM 21 (where the linker picks the scrambled copy). The ODR violation is undefined behavior regardless of whether it manifests.

### Upstream Fix

Introduced in V8 commit [`0d102357`](https://github.com/v8/v8/commit/0d102357e550361c9bab644f87c432894889ff39), fixed in V8 commit [`65ce14d8`](https://github.com/v8/v8/commit/65ce14d8731e929584344a0d65d6efd2296fa797) — [Chromium bug 424006386](https://issues.chromium.org/issues/424006386).

The upstream fix removes the `std::hash<T>` specialization and changes V8's internal code to use `base::hash<T>` explicitly (3 files: `hashing.h`, `profile-generator.h`, `canonical-types.h`). Node.js hasn't yet picked up this fix in any 24.x release.

### Recommended Fix

Backport the upstream V8 fix as a patch in `v24.nix` (all 3 files). This fixes the root cause on all platforms and removes the need for the `llvmPackages_20` pin.

### References

- Upstream V8 fix: https://github.com/v8/v8/commit/65ce14d8731e929584344a0d65d6efd2296fa797
- Upstream V8 bug: https://issues.chromium.org/issues/424006386
- Introduced in: https://github.com/v8/v8/commit/0d102357e550361c9bab644f87c432894889ff39
- Node 24 `hashing.h` override: https://github.com/nodejs/node/blob/v24.x/deps/v8/src/base/hashing.h#L364-L369
- LLVM (trigger): https://github.com/llvm/llvm-project/pull/140407
- Hydra build 24.15.0 (failed): https://hydra.nixos.org/build/329352653
- Hydra build 24.14.1 (passed): https://hydra.nixos.org/build/327049751
