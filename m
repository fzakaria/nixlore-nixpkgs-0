From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] nodejs_24: limit pinning of LLVM to darwin
Date: Mon, 06 Jul 2026 11:55:07 +0000
Message-ID: <538950.patch.5d05c97bb673@nixpkgs.nixlore.dev>
In-Reply-To: <538950@nixpkgs.nixlore.dev>
References: <538950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538950/commits/5d05c97bb67364c469fd81eda29e6e400aa986d4
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 22eda77d98d8ce851be280be2310a53405e136f2)
---
 pkgs/development/web/nodejs/v24.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/web/nodejs/v24.nix b/pkgs/development/web/nodejs/v24.nix
index ca6a16ddf1ba..823cd488c5b8 100644
--- a/pkgs/development/web/nodejs/v24.nix
+++ b/pkgs/development/web/nodejs/v24.nix
@@ -9,11 +9,15 @@
 }:
 
 let
-  buildNodejs = callPackage ./nodejs.nix {
-    inherit openssl;
-    python = python3;
-    stdenv = buildPackages.llvmPackages_20.libcxxStdenv;
-  };
+  buildNodejs =
+    callPackage ./nodejs.nix {
+      inherit openssl;
+      python = python3;
+    }
+    // lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+      # libcxx21 makes FD tracking unreliable on Darwin. Pinning to libcxx20:
+      stdenv = buildPackages.llvmPackages_20.libcxxStdenv;
+    };
 
   gypPatches =
     if stdenv.buildPlatform.isDarwin then
