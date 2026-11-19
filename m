From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/37] php.extensions.pdlib: use `finalAttrs` pattern
Date: Thu, 19 Nov 2026 17:43:42 +0000
Message-ID: <590531.patch.c1cf644ece82@nixpkgs.nixlore.dev>
In-Reply-To: <590531@nixpkgs.nixlore.dev>
References: <590531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590531/commits/c1cf644ece824e25085e5e4999af7c8edd5ab5c1
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/pdlib/default.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/php-packages/pdlib/default.nix b/pkgs/development/php-packages/pdlib/default.nix
index 646e47fb30a9..383441e114d4 100644
--- a/pkgs/development/php-packages/pdlib/default.nix
+++ b/pkgs/development/php-packages/pdlib/default.nix
@@ -6,17 +6,15 @@
   pkg-config,
   dlib,
 }:
-let
+
+buildPecl (finalAttrs: {
   pname = "pdlib";
   version = "1.1.0";
-in
-buildPecl {
-  inherit pname version;
 
   src = fetchFromGitHub {
     owner = "goodspb";
     repo = "pdlib";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-AKZ3F2XzEQCeZkacSXBinxeGQrHBmqjP7mDGQ3RBAiE=";
   };
 
@@ -30,4 +28,4 @@ buildPecl {
     homepage = "https://github.com/goodspb/pdlib";
     teams = [ lib.teams.php ];
   };
-}
+})
