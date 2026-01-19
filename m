From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix: Fix build on big-endian platforms
Date: Mon, 19 Jan 2026 17:40:41 +0000
Message-ID: <481712.patch.2aa49d5949bb@nixpkgs.nixlore.dev>
In-Reply-To: <481712@nixpkgs.nixlore.dev>
References: <481712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481712/commits/2aa49d5949bb57bd71e158370431b4e61cbe0822
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package-management/nix/modular/src/libstore/package.nix  | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/package-management/nix/modular/src/libstore/package.nix b/pkgs/tools/package-management/nix/modular/src/libstore/package.nix
index 30312d05fdba..11aee41a57cf 100644
--- a/pkgs/tools/package-management/nix/modular/src/libstore/package.nix
+++ b/pkgs/tools/package-management/nix/modular/src/libstore/package.nix
@@ -8,6 +8,7 @@
   nix-util,
   boost,
   curl,
+  aws-c-common,
   aws-sdk-cpp,
   aws-crt-cpp,
   libseccomp,
@@ -24,7 +25,9 @@
 
   withAWS ?
     # Default is this way because there have been issues building this dependency
-    stdenv.hostPlatform == stdenv.buildPlatform && (stdenv.isLinux || stdenv.isDarwin),
+    stdenv.hostPlatform == stdenv.buildPlatform
+    && (stdenv.isLinux || stdenv.isDarwin)
+    && lib.meta.availableOn stdenv.hostPlatform aws-c-common,
 }:
 
 mkMesonLibrary (finalAttrs: {
