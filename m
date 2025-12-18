From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rpPPPoE: update src
Date: Thu, 18 Dec 2025 05:46:51 +0000
Message-ID: <471893.patch.e3504872fdc9@nixpkgs.nixlore.dev>
In-Reply-To: <471893@nixpkgs.nixlore.dev>
References: <471893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471893/commits/e3504872fdc9220e6b5df3e0a60503b894182701
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reference: https://repology.org/project/rp-pppoe/information
Reference: https://github.com/NixOS/nixpkgs/issues/471645
---
 pkgs/by-name/rp/rpPPPoE/package.nix | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/rp/rpPPPoE/package.nix b/pkgs/by-name/rp/rpPPPoE/package.nix
index 926a19acb160..04be5ad93585 100644
--- a/pkgs/by-name/rp/rpPPPoE/package.nix
+++ b/pkgs/by-name/rp/rpPPPoE/package.nix
@@ -1,19 +1,18 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
+  fetchFromGitea,
   ppp,
 }:
-let
-in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "rp-pppoe";
   version = "4.0";
 
-  src = fetchFromGitHub {
-    owner = "dfskoll";
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "dskoll";
     repo = "rp-pppoe";
-    rev = version;
+    tag = finalAttrs.version;
     hash = "sha256-2y26FVxVn8sU9/E2yJeJmbhAeOB0Go7EUPMU9H58H6U=";
   };
 
@@ -45,4 +44,4 @@ stdenv.mkDerivation rec {
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [ DictXiong ];
   };
-}
+})
