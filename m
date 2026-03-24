From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] glibc: 2.42-51 -> 2.43-21
Date: Tue, 24 Mar 2026 03:54:07 +0000
Message-ID: <502924.patch.f64a34bf89ae@nixpkgs.nixlore.dev>
In-Reply-To: <502924@nixpkgs.nixlore.dev>
References: <502924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502924/commits/f64a34bf89aeba3a16dc94410fcdf9ab1436fcba
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update the main glibc from 2.42 to 2.43.

Changes:
- Replace 2.42-master.patch with 2.43-master.patch (21 commits from
  the stable branch)
- Rebase dont-use-system-ld-so-cache.patch for elf/Makefile and
  elf/ldconfig.c changes
- Rebase 0001-Revert-...BASH...patch for copyright year and line
  number changes
- Rebase 0001-aarch64-math-vector.h-add-NVCC-include-guard.patch for
  restructured math-vector.h
- Drop fix-x64-abi.patch: upstream has had a proper assembly fix in
  sysdeps/x86_64/tls_get_addr.S since glibc 2.27, making this
  C-level workaround redundant

glibc 2.43 introduces C23 const-preserving macros for strchr, strstr,
memchr and similar functions. Combined with GCC 15's default -std=gnu23
mode, packages using -Werror will fail with -Wdiscarded-qualifiers when
assigning these return values to non-const pointers. libfaketime is
patched here as it's in the nixosTests.simple closure.

Includes two CVE fixes:
- CVE-2026-4437: resolv: Count records correctly
- CVE-2026-4438: resolv: Check hostname for validity
---
 pkgs/by-name/li/libfaketime/package.nix       |     6 +-
 ...l-usage-of-BASH-or-BASH-in-installed.patch |    83 +-
 ...math-vector.h-add-NVCC-include-guard.patch |    15 +-
 .../libraries/glibc/2.42-master.patch         |  7156 -----------
 .../libraries/glibc/2.43-master.patch         | 10708 ++++++++++++++++
 pkgs/development/libraries/glibc/common.nix   |    18 +-
 .../glibc/dont-use-system-ld-so-cache.patch   |    46 +-
 .../libraries/glibc/fix-x64-abi.patch         |    35 -
 8 files changed, 10794 insertions(+), 7273 deletions(-)
 delete mode 100644 pkgs/development/libraries/glibc/2.42-master.patch
 create mode 100644 pkgs/development/libraries/glibc/2.43-master.patch
 delete mode 100644 pkgs/development/libraries/glibc/fix-x64-abi.patch

[nixlore: this patch is 666119 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/li/libfaketime/package.nix b/pkgs/by-name/li/libfaketime/package.nix
diff --git a/pkgs/development/libraries/glibc/0001-Revert-Remove-all-usage-of-BASH-or-BASH-in-installed.patch b/pkgs/development/libraries/glibc/0001-Revert-Remove-all-usage-of-BASH-or-BASH-in-installed.patch
diff --git a/pkgs/development/libraries/glibc/0001-aarch64-math-vector.h-add-NVCC-include-guard.patch b/pkgs/development/libraries/glibc/0001-aarch64-math-vector.h-add-NVCC-include-guard.patch
diff --git a/pkgs/development/libraries/glibc/2.42-master.patch b/pkgs/development/libraries/glibc/2.42-master.patch
diff --git a/pkgs/development/libraries/glibc/2.43-master.patch b/pkgs/development/libraries/glibc/2.43-master.patch
diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
diff --git a/pkgs/development/libraries/glibc/dont-use-system-ld-so-cache.patch b/pkgs/development/libraries/glibc/dont-use-system-ld-so-cache.patch
diff --git a/pkgs/development/libraries/glibc/fix-x64-abi.patch b/pkgs/development/libraries/glibc/fix-x64-abi.patch

The whole patch: https://github.com/NixOS/nixpkgs/commit/f64a34bf89aeba3a16dc94410fcdf9ab1436fcba.patch
