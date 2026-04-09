From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ceph: 19.2.3 -> 20.2.1
Date: Thu, 09 Apr 2026 14:15:22 +0000
Message-ID: <494583.c4214936126@nixpkgs.nixlore.dev>
In-Reply-To: <494583@nixpkgs.nixlore.dev>
References: <494583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494583#issuecomment-4214936126
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somewhat separately, and not blocking this PR:

## Potential cleanups

I also ran thye Claude LLM to analyse the difference between our packaging and Arch's.
A couple differences stood out:

* Arch uses `fuse3` for Ceph, nixpkgs `fuse2`. Might be good to upgrade in the future.
* Arch has some more patches for tests.

Based on this, I also let it run a quick analysis of our declared nix dependencies vs the Ceph 20.2.1 source code tree and git repo history.
This suggests we can probably trim the dependencies, but I haven't had the time yet to fully verify it, and we can also do that in a separate PR.

Expand Claude Opus 4.6 1M with Reasoning analysis (LLM output)
## Stale dependencies and CMake options in the Nix Ceph 20 package

Cross-referenced [`ceph.nix`](nix-channel/nixpkgs/pkgs/by-name/ce/ceph/ceph.nix) against Ceph 20.2.1's `CMakeLists.txt` (tag `v20.2.1`).

### Dependencies no longer used by Ceph 20

| Nix dependency | Status in Ceph 20 | Details |
|---|---|---|
| `cryptopp` | **Removed.** | Ceph dropped NSS/cryptopp entirely; uses only OpenSSL now (commit `79edb93`: "get rid of NSS entirely", commit `b9986374`: "drop USE_OPENSSL as OpenSSL is obligatory"). `CRYPTO_LIBS` is hardcoded to `OpenSSL::Crypto` in `CMakeLists.txt` line 499. |
| `nss` | **Removed.** | Same as above. |
| `nspr` | **Removed.** | Same as above. |
| `libs3` | **Removed.** | No reference to `libs3`/`LIBS3` anywhere in Ceph 20's CMake or source CMakeLists. |
| `libatomic_ops` | **Removed.** | No reference to `libatomic_ops`/`LIBATOMIC_OPS` anywhere in Ceph 20's CMake. |
| `zfs` | **Removed.** | `WITH_ZFS` was explicitly removed (commit `52be40e256b`: "cmake/os: remove WITH_ZFS option"). |
| `yasm` | **Unnecessary.** | Not referenced in Ceph 20's CMake. ISA-L's bundled autoconf build can use yasm as a fallback for nasm, but since Nix provides `nasm` directly, yasm is unneeded. (The `unset AS` workaround and `nasm` dep are still needed because ISA-L is still bundled and its `configure` checks for nasm.) |
| `libxml2` | **Removed.** | No reference to `libxml2`/`LibXml2` in any `CMakeLists.txt` in Ceph 20. |
| `bzip2` | **Removed.** | No direct reference in Ceph 20's CMake (only inside the bundled `FindBoost.cmake` for Windows). |
| `cunit` | **Effectively unused.** | Only referenced by `cmake/modules/BuildSPDK.cmake` for SPDK builds, which are disabled (`WITH_SPDK` defaults OFF and is not enabled). |
| `libedit` | **Removed.** | No reference to `libedit`/`LIBEDIT`/`EditLine` in Ceph 20's CMake. |
| `gtest` + `WITH_SYSTEM_GTEST` | **Unused.** | No `find_package(GTest)` or `WITH_SYSTEM_GTEST` in Ceph 20's top-level CMake. GTest is only used in test subdirectories, and Nix builds with `-DWITH_TESTS=OFF`. |

### Dead Nix code to clean up

The entire crypto selection block in [`ceph.nix`](nix-channel/nixpkgs/pkgs/by-name/ce/ceph/ceph.nix:100) (lines 100-147) is dead code:
- The `assert cryptopp != null || (nss != null && nspr != null)` on line 101
- `optCryptopp`, `optNss`, `optNspr` variables
- `cryptoStr`, `cryptoLibsMap` logic
- `cryptoLibsMap.${cryptoStr}` in `buildInputs`

These `shouldUsePkg` / `opt*` wrappers are dead:
- `optYasm` (yasm unnecessary)
- `optLibatomic_ops` (libatomic_ops removed)
- `optLibs3` (libs3 removed)
- `optZfs` (ZFS removed)
- `optLibedit` (libedit removed)

The `hasRadosgw` condition (line 126: `optExpat != null && optCurl != null && optLibedit != null`) should be simplified: `expat` and `curl` are still used by RGW (`find_package(EXPAT REQUIRED)` on line 542, `find_package(CURL ...)` on line 495), but `libedit` is no longer part of the equation.

### Summary of removable items

**From function arguments and `buildInputs`:**
- `cryptopp`, `nss`, `nspr` (and all associated crypto logic)
- `libs3`
- `libatomic_ops`
- `yasm`
- `zfs`
- `libxml2`
- `bzip2`
- `cunit`
- `libedit`
- `gtest` + the `(lib.cmakeBool "WITH_SYSTEM_GTEST" true)` cmake flag

**Still needed:** `expat`, `curl`, `fuse` (should upgrade to `fuse3`), `nasm`, and the `unset AS` workaround.
