From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-kadmin-rs: remove explicit pythonImportsCheckHook, use finalAttrs, tag
Date: Sat, 08 Aug 2026 23:06:07 +0000
Message-ID: <550633.patch.09a187518782@nixpkgs.nixlore.dev>
In-Reply-To: <550633@nixpkgs.nixlore.dev>
References: <550633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550633/commits/09a1875187824c595597a26dc8cd2bf773996ab7
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pythonImportsCheckHook is automatically added via buildPythonPackage.
---
 .../python-modules/python-kadmin-rs/default.nix      | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/python-kadmin-rs/default.nix b/pkgs/development/python-modules/python-kadmin-rs/default.nix
index 393313189c24..97ec9779d83b 100644
--- a/pkgs/development/python-modules/python-kadmin-rs/default.nix
+++ b/pkgs/development/python-modules/python-kadmin-rs/default.nix
@@ -3,12 +3,11 @@
   pkgs,
   fetchFromGitHub,
   rustPlatform,
-  pythonImportsCheckHook,
   buildPythonPackage,
   pkg-config,
   heimdal,
 }:
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "python-kadmin-rs";
   version = "0.7.2";
   pyproject = true;
@@ -16,12 +15,12 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "authentik-community";
     repo = "kadmin-rs";
-    rev = "kadmin/version/${version}";
+    tag = "kadmin/version/${finalAttrs.version}";
     hash = "sha256-zl0N6cIcRFsShKOc3aazYsTlEBXpnymP9nsdaBky1OE=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit src;
+    inherit (finalAttrs) src;
     hash = "sha256-NXPc8hssmMXcmuK15oF5CIV+cUAmRoml6BXYhIkRdvI=";
   };
 
@@ -60,7 +59,6 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [
     pkg-config
-    pythonImportsCheckHook
     rustPlatform.bindgenHook
     rustPlatform.cargoSetupHook
     rustPlatform.maturinBuildHook
@@ -73,11 +71,11 @@ buildPythonPackage rec {
   meta = {
     description = "Rust and Python interfaces to the Kerberos administration interface (kadm5)";
     homepage = "https://github.com/authentik-community/kadmin-rs";
-    changelog = "https://github.com/authentik-community/kadmin-rs/releases/tag/kadmin%2Fversion%2F${version}";
+    changelog = "https://github.com/authentik-community/kadmin-rs/releases/tag/kadmin%2Fversion%2F${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       jvanbruegge
       risson
     ];
   };
-}
+})
