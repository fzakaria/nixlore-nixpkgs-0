From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] dep-scan: 6.0.0b3 -> 6.0.0b5
Date: Tue, 25 Nov 2025 08:34:30 +0000
Message-ID: <464841.patch.e700f7522ce9@nixpkgs.nixlore.dev>
In-Reply-To: <464841@nixpkgs.nixlore.dev>
References: <464841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464841/commits/e700f7522ce92c70f0606410ced6a43b7752bcfc
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/dep-scan/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/de/dep-scan/package.nix b/pkgs/by-name/de/dep-scan/package.nix
index 9defda91b7f5..e03491fea2f0 100644
--- a/pkgs/by-name/de/dep-scan/package.nix
+++ b/pkgs/by-name/de/dep-scan/package.nix
@@ -3,21 +3,20 @@
   fetchFromGitHub,
   python3Packages,
   writableTmpDirAsHomeHook,
-  makeWrapper,
   cdxgen,
   nixosTests,
 }:
 
 python3Packages.buildPythonApplication rec {
   pname = "dep-scan";
-  version = "6.0.0b3";
+  version = "6.0.0b5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "owasp-dep-scan";
     repo = "dep-scan";
     tag = "v${version}";
-    hash = "sha256-GdrFsECcBZ2J47ojM33flqOtrY3avchGpsZk6pt8Aks=";
+    hash = "sha256-D+ILgWifIV27CG4aJUHeI6F7ASomS0iyAG0beIIzJNk=";
   };
 
   build-system = with python3Packages; [ setuptools ];
@@ -29,6 +28,7 @@ python3Packages.buildPythonApplication rec {
     defusedxml
     ds-analysis-lib
     ds-reporting-lib
+    ds-server-lib
     ds-xbom-lib
     jinja2
     oras
@@ -43,6 +43,7 @@ python3Packages.buildPythonApplication rec {
 
   nativeCheckInputs = with python3Packages; [
     httpretty
+    pytest-asyncio
     pytest-cov-stub
     pytestCheckHook
     writableTmpDirAsHomeHook
