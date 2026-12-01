From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/26] libamplsolver: use replaceVars instead of substitute
Date: Tue, 01 Dec 2026 00:00:04 +0000
Message-ID: <595864.patch.ed8fe8f61102@nixpkgs.nixlore.dev>
In-Reply-To: <595864@nixpkgs.nixlore.dev>
References: <595864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595864/commits/ed8fe8f61102508d0603a09005358c8cb75d3317
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libamplsolver/package.nix | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/li/libamplsolver/package.nix b/pkgs/by-name/li/libamplsolver/package.nix
index e96a3604f7ec..2c89b1135066 100644
--- a/pkgs/by-name/li/libamplsolver/package.nix
+++ b/pkgs/by-name/li/libamplsolver/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  substitute,
+  replaceVars,
   fetchFromGitHub,
 }:
 
@@ -18,13 +18,8 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   patches = [
-    (substitute {
-      src = ./libamplsolver-sharedlib.patch;
-      substitutions = [
-        "--replace"
-        "@sharedlibext@"
-        "${stdenv.hostPlatform.extensions.sharedLibrary}"
-      ];
+    (replaceVars ./libamplsolver-sharedlib.patch {
+      sharedlibext = stdenv.hostPlatform.extensions.sharedLibrary;
     })
   ];
 
