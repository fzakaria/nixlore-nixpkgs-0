From: "kilianar" <mail@kilianar.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] eduvpn-client: 4.6.0 -> 4.7.2
Date: Wed, 30 Sep 2026 10:27:38 +0000
Message-ID: <568572.patch.9f91ae17eebc@nixpkgs.nixlore.dev>
In-Reply-To: <568572@nixpkgs.nixlore.dev>
References: <568572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568572/commits/9f91ae17eebcf1a141544e22022decb0c5dc4146
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://codeberg.org/eduVPN/linux-app/releases/tag/4.7.2
---
 pkgs/by-name/ed/eduvpn-client/package.nix | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ed/eduvpn-client/package.nix b/pkgs/by-name/ed/eduvpn-client/package.nix
index 9b88183a60b4..e3cd672383fe 100644
--- a/pkgs/by-name/ed/eduvpn-client/package.nix
+++ b/pkgs/by-name/ed/eduvpn-client/package.nix
@@ -13,14 +13,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "eduvpn-client";
-  version = "4.6.0";
+  version = "4.7.2";
   pyproject = true;
 
   src = fetchFromCodeberg {
     owner = "eduVPN";
     repo = "linux-app";
-    rev = finalAttrs.version;
-    hash = "sha256-oI/hc1XAddXGtwaLY6+zFoshs82lDTRESF4+xUmi+jc=";
+    tag = finalAttrs.version;
+    hash = "sha256-vJZ2C4z5qB5wWwl9LPyaDj60Lne1jcbLml/4Q5tTC/o=";
   };
 
   nativeBuildInputs = [
@@ -36,19 +36,18 @@ python3Packages.buildPythonApplication (finalAttrs: {
     networkmanager
   ];
 
-  propagatedBuildInputs = with python3Packages; [
+  build-system = [ python3Packages.setuptools ];
+
+  dependencies = with python3Packages; [
     eduvpn-common
     pygobject3
-    setuptools
   ];
 
   postInstall = ''
     ln -s $out/${python3Packages.python.sitePackages}/eduvpn/data/share/ $out/share
   '';
 
-  checkInputs = with python3Packages; [
-    pytestCheckHook
-  ];
+  nativeCheckInputs = [ python3Packages.pytestCheckHook ];
 
   meta = {
     changelog = "https://codeberg.org/eduVPN/linux-app/raw/tag/${finalAttrs.version}/CHANGES.md";
