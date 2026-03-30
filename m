From: "langsjo" <104687438+langsjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rmg: patch includes that cause errors
Date: Mon, 30 Mar 2026 03:48:21 +0000
Message-ID: <504878.patch.87c1819bc64d@nixpkgs.nixlore.dev>
In-Reply-To: <504878@nixpkgs.nixlore.dev>
References: <504878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504878/commits/87c1819bc64de6d5f1b32dff9abb4fead2162944
X-GitHub-Login: langsjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 28923d5072f76ef8296ce1165b626ac654ba5a3b)
---
 pkgs/by-name/rm/rmg/package.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/by-name/rm/rmg/package.nix b/pkgs/by-name/rm/rmg/package.nix
index fe3fd28bae09..9ea6e2b1fcce 100644
--- a/pkgs/by-name/rm/rmg/package.nix
+++ b/pkgs/by-name/rm/rmg/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch2,
   gitUpdater,
   boost,
   cmake,
@@ -39,6 +40,20 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-XMYHzPE5h9gD1fpN8b5YwOpY5zYCsYYQnof2MHDHa3E=";
   };
 
+  # Fixes include errors from including minizip libraries
+  patches = [
+    (fetchpatch2 {
+      name = "0000-fix-minizip-include-archive";
+      url = "https://github.com/Rosalie241/RMG/commit/7e4e402f277803d3a998e96ea04064063bd1551a.patch";
+      hash = "sha256-uyEYv2r7J2nou9AHkezEX0LS/mOnIa6lbQqhxHY9ibo=";
+    })
+    (fetchpatch2 {
+      name = "0001-fix-minizip-include-mupen64plus-core";
+      url = "https://github.com/Rosalie241/RMG/commit/8ee3410680c247dcfee806562073626a0b7bf46b.patch";
+      hash = "sha256-29zg90ScPNizWq3BzNuM6yfCwmMXRYFfbjOg3YpCrGI=";
+    })
+  ];
+
   nativeBuildInputs = [
     cmake
     nasm
