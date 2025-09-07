From: "Sun YangKai" <sunk67188@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux: fix include path when build with ccache warpped clang
Date: Sun, 07 Sep 2025 10:30:43 +0000
Message-ID: <440872.patch.b4f0bcff0f70@nixpkgs.nixlore.dev>
In-Reply-To: <440872@nixpkgs.nixlore.dev>
References: <440872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440872/commits/b4f0bcff0f7006059af634ade9dbada679182aaf
X-GitHub-Login: SaltyKitkat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix e9b2edb4916328647571aee01b2a83c02e585df5
---
 pkgs/os-specific/linux/kernel/common-flags.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/common-flags.nix b/pkgs/os-specific/linux/kernel/common-flags.nix
index 2fb92049195d..410a112825ee 100644
--- a/pkgs/os-specific/linux/kernel/common-flags.nix
+++ b/pkgs/os-specific/linux/kernel/common-flags.nix
@@ -26,9 +26,15 @@
   "CROSS_COMPILE=${stdenv.cc.targetPrefix}"
 ]
 # Add the built in headers the kernel needs
-++ lib.optionals (stdenv.cc.isClang) [
-  "CFLAGS_MODULE=-I${lib.getLib stdenv.cc.cc}/lib/clang/${lib.versions.major stdenv.cc.cc.version}/include"
-  "CFLAGS_KERNEL=-I${lib.getLib stdenv.cc.cc}/lib/clang/${lib.versions.major stdenv.cc.cc.version}/include"
-]
+++ lib.optionals (stdenv.cc.isClang) (
+  let
+    clangLib = lib.getLib stdenv.cc.cc;
+    majorVer = lib.versions.major clangLib.version;
+  in
+  [
+    "CFLAGS_MODULE=-I${clangLib}/lib/clang/${majorVer}/include"
+    "CFLAGS_KERNEL=-I${clangLib}/lib/clang/${majorVer}/include"
+  ]
+)
 ++ (stdenv.hostPlatform.linux-kernel.makeFlags or [ ])
 ++ extraMakeFlags
