From: "Yifei Sun" <ysun@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swiftPackages.swiftc: fix malformed NixCC.h hunk
Date: Mon, 23 Nov 2026 13:58:36 +0000
Message-ID: <592136.patch.29a5e1be5635@nixpkgs.nixlore.dev>
In-Reply-To: <592136@nixpkgs.nixlore.dev>
References: <592136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592136/commits/29a5e1be5635775d4cfb42cae519bb45f9e0cdcd
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...1-Read-C-and-C-stdlib-flags-from-the-wrapped-compiler.patch | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftc/patches/6.4/0001-Read-C-and-C-stdlib-flags-from-the-wrapped-compiler.patch b/pkgs/development/compilers/swift/by-name/sw/swiftc/patches/6.4/0001-Read-C-and-C-stdlib-flags-from-the-wrapped-compiler.patch
index a397f7ad9d90..ca3960adce35 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swiftc/patches/6.4/0001-Read-C-and-C-stdlib-flags-from-the-wrapped-compiler.patch
+++ b/pkgs/development/compilers/swift/by-name/sw/swiftc/patches/6.4/0001-Read-C-and-C-stdlib-flags-from-the-wrapped-compiler.patch
@@ -36,6 +36,9 @@ index 00000000000..d19fac1d4b3
 +// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
 +#pragma once
 +
++#include "llvm/TargetParser/Host.h"
++#include "llvm/TargetParser/Triple.h"
++
 +#include <string>
 +#include <vector>
 +
