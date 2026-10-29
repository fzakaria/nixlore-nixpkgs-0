From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ha-silabs-firmware-client: 0.3.0 -> 0.4.0
Date: Thu, 29 Oct 2026 03:43:34 +0000
Message-ID: <580367.patch.6e5fc0785051@nixpkgs.nixlore.dev>
In-Reply-To: <580367@nixpkgs.nixlore.dev>
References: <580367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580367/commits/6e5fc0785051c83c4c697cfd54ef422c546fde5c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/home-assistant-libs/ha-silabs-firmware-client/compare/v0.3.0...v0.4.0

Changelog: https://github.com/home-assistant-libs/ha-silabs-firmware-client/releases/tag/v0.4.0
---
 .../ha-silabs-firmware-client/default.nix     | 20 +++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/ha-silabs-firmware-client/default.nix b/pkgs/development/python-modules/ha-silabs-firmware-client/default.nix
index dbe4b27569dd..dc7d777b3c5e 100644
--- a/pkgs/development/python-modules/ha-silabs-firmware-client/default.nix
+++ b/pkgs/development/python-modules/ha-silabs-firmware-client/default.nix
@@ -4,6 +4,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   lib,
+  pyprojectVersionPatchHook,
   pytest-asyncio,
   pytestCheckHook,
   pythonOlder,
@@ -11,9 +12,9 @@
   yarl,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "ha-silabs-firmware-client";
-  version = "0.3.0";
+  version = "0.4.0";
   pyproject = true;
 
   disabled = pythonOlder "3.13";
@@ -21,16 +22,19 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "home-assistant-libs";
     repo = "ha-silabs-firmware-client";
-    tag = "v${version}";
-    hash = "sha256-OCDMJtcgBfVKATJQgqH/YuEU8112tSBjqT81jDUu4b8=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-f2Lu1bzbmEfXvmefeBGC62I5mht6v84/xc5cXP8tck8=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail ', "setuptools-git-versioning<3"' "" \
-      --replace-fail 'dynamic = ["version"]' 'version = "${version}"'
+      --replace-fail ', "setuptools-git-versioning<3"' ""
   '';
 
+  nativeBuildInputs = [
+    pyprojectVersionPatchHook
+  ];
+
   build-system = [ setuptools ];
 
   dependencies = [
@@ -47,10 +51,10 @@ buildPythonPackage rec {
   ];
 
   meta = {
-    changelog = "https://github.com/home-assistant-libs/ha-silabs-firmware-client/releases/tag/${src.tag}";
+    changelog = "https://github.com/home-assistant-libs/ha-silabs-firmware-client/releases/tag/${finalAttrs.src.tag}";
     description = "Home Assistant client for firmwares released with silabs-firmware-builder";
     homepage = "https://github.com/home-assistant-libs/ha-silabs-firmware-client";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ dotlambda ];
   };
-}
+})
