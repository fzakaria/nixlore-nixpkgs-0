From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] starpls: 0.1.22-unstable-2025-12-30 -> 0.1.22
Date: Sat, 30 Aug 2025 13:27:41 +0000
Message-ID: <438622.patch.d9c8614245ed@nixpkgs.nixlore.dev>
In-Reply-To: <438622@nixpkgs.nixlore.dev>
References: <438622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438622/commits/d9c8614245ed5ff28d51fa56ecaf4bc9dc47019a
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/starpls/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/st/starpls/package.nix b/pkgs/by-name/st/starpls/package.nix
index 190132b18cc1..0f115597fae8 100644
--- a/pkgs/by-name/st/starpls/package.nix
+++ b/pkgs/by-name/st/starpls/package.nix
@@ -7,12 +7,12 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "starpls";
-  version = "0.1.22-unstable-2025-12-30";
+  version = "0.1.22";
 
   src = fetchFromGitHub {
     owner = "withered-magic";
     repo = "starpls";
-    rev = "db21acd3cb24893315dd601484c7d40689589e9a";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-t9kdpBKyGM61CKhtfO5urVVzyKpL0bX0pZuf0djDdCw=";
   };
 
@@ -30,9 +30,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     tests.version = testers.testVersion {
       package = finalAttrs.finalPackage;
       command = "starpls version";
-      version = "v${
-        lib.strings.substring 0 (builtins.stringLength finalAttrs.version - 6) finalAttrs.version
-      }";
+      version = "v${finalAttrs.version}";
     };
   };
 
