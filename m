From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs_24: fix typo in derivation
Date: Sun, 28 Jun 2026 15:50:30 +0000
Message-ID: <536344.patch.38c44143d786@nixpkgs.nixlore.dev>
In-Reply-To: <536344@nixpkgs.nixlore.dev>
References: <536344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536344/commits/38c44143d78644394f0b50c5695904c58e33c213
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/nodejs/v24.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/web/nodejs/v24.nix b/pkgs/development/web/nodejs/v24.nix
index 823cd488c5b8..3388b484ebe8 100644
--- a/pkgs/development/web/nodejs/v24.nix
+++ b/pkgs/development/web/nodejs/v24.nix
@@ -9,15 +9,16 @@
 }:
 
 let
-  buildNodejs =
-    callPackage ./nodejs.nix {
+  buildNodejs = callPackage ./nodejs.nix (
+    {
       inherit openssl;
       python = python3;
     }
     // lib.optionalAttrs stdenv.hostPlatform.isDarwin {
       # libcxx21 makes FD tracking unreliable on Darwin. Pinning to libcxx20:
       stdenv = buildPackages.llvmPackages_20.libcxxStdenv;
-    };
+    }
+  );
 
   gypPatches =
     if stdenv.buildPlatform.isDarwin then
