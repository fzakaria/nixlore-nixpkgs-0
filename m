From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] pdfium: add passthru.tests.clang for linux
Date: Mon, 27 Apr 2026 04:31:47 +0000
Message-ID: <513864.patch.b334b8423062@nixpkgs.nixlore.dev>
In-Reply-To: <513864@nixpkgs.nixlore.dev>
References: <513864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513864/commits/b334b842306207ac8cda0ff6afb446b72ef7db5e
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex, gpt-5.4 xhigh
---
 pkgs/by-name/pd/pdfium/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/pd/pdfium/package.nix b/pkgs/by-name/pd/pdfium/package.nix
index 5752ad23f0b4..8639ed396052 100644
--- a/pkgs/by-name/pd/pdfium/package.nix
+++ b/pkgs/by-name/pd/pdfium/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  pdfium,
   stdenv,
   fetchurl,
   fetchzip,
@@ -377,6 +378,11 @@ stdenv.mkDerivation (finalAttrs: {
         versionInfo.patch
       ]
     );
+    tests = lib.optionalAttrs stdenv.hostPlatform.isLinux {
+      clang = pdfium.override {
+        stdenv = llvmPackages.stdenv;
+      };
+    };
   };
 
   meta = {
