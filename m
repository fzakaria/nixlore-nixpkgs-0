From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] clickgen: use finalAttrs
Date: Sat, 16 May 2026 01:37:16 +0000
Message-ID: <520684.patch.09745cf3e987@nixpkgs.nixlore.dev>
In-Reply-To: <520684@nixpkgs.nixlore.dev>
References: <520684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520684/commits/09745cf3e9876ea80e12c6df2c01fa276372eb2c
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/clickgen/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/clickgen/default.nix b/pkgs/development/python-modules/clickgen/default.nix
index fabd5ac9914f..474f81daad12 100644
--- a/pkgs/development/python-modules/clickgen/default.nix
+++ b/pkgs/development/python-modules/clickgen/default.nix
@@ -13,7 +13,7 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "clickgen";
   version = "2.2.5";
   pyproject = true;
@@ -21,7 +21,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "ful1e5";
     repo = "clickgen";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-yFEkE1VyeHBuebpsumc6CTvv2kpAw7XAWlyUlXibqz0=";
   };
 
@@ -57,4 +57,4 @@ buildPythonPackage rec {
     # ld: unknown option: -zdefs
     broken = stdenv.hostPlatform.isDarwin;
   };
-}
+})
