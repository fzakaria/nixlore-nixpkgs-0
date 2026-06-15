From: "Artur Manuel" <amadaluzia@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rmg: 0.8.9 -> 0.9.0
Date: Mon, 15 Jun 2026 15:58:23 +0000
Message-ID: <532003.patch.b3b897b4956e@nixpkgs.nixlore.dev>
In-Reply-To: <532003@nixpkgs.nixlore.dev>
References: <532003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532003/commits/b3b897b4956ef4056f248e26b1e9054b9a73ddd2
X-GitHub-Login: amadaluzia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rm/rmg/package.nix | 19 ++-----------------
 1 file changed, 2 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/rm/rmg/package.nix b/pkgs/by-name/rm/rmg/package.nix
index 8f5707c82b09..8192570ab4f8 100644
--- a/pkgs/by-name/rm/rmg/package.nix
+++ b/pkgs/by-name/rm/rmg/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch2,
   gitUpdater,
   boost,
   cmake,
@@ -31,29 +30,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rmg";
-  version = "0.8.9";
+  version = "0.9.0";
 
   src = fetchFromGitHub {
     owner = "Rosalie241";
     repo = "RMG";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-L8fA2D1BQWhJiygHmbOmINBFk27X2Vd7zHCGnElM9EE=";
+    hash = "sha256-7ULpuecg8n5AEpWEYIln2SQV6CsGKMyO9ZHT71bDcIg=";
   };
 
-  # Fixes include errors from including minizip libraries
-  patches = [
-    (fetchpatch2 {
-      name = "0000-fix-minizip-include-archive";
-      url = "https://github.com/Rosalie241/RMG/commit/7e4e402f277803d3a998e96ea04064063bd1551a.patch";
-      hash = "sha256-uyEYv2r7J2nou9AHkezEX0LS/mOnIa6lbQqhxHY9ibo=";
-    })
-    (fetchpatch2 {
-      name = "0001-fix-minizip-include-mupen64plus-core";
-      url = "https://github.com/Rosalie241/RMG/commit/8ee3410680c247dcfee806562073626a0b7bf46b.patch";
-      hash = "sha256-29zg90ScPNizWq3BzNuM6yfCwmMXRYFfbjOg3YpCrGI=";
-    })
-  ];
-
   nativeBuildInputs = [
     cmake
     nasm
