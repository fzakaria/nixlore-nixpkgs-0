From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] python3Packages.lifx-emulator-core: 3.10.0 -> 3.12.4
Date: Wed, 07 Oct 2026 16:30:33 +0000
Message-ID: <571402.patch.d54c80329811@nixpkgs.nixlore.dev>
In-Reply-To: <571402@nixpkgs.nixlore.dev>
References: <571402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571402/commits/d54c8032981164c809d28a6d6dce6b417947bd49
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Djelibeybi/lifx-emulator/compare/core-v3.10.0...core-v3.12.4
---
 .../python-modules/lifx-emulator-core/default.nix           | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lifx-emulator-core/default.nix b/pkgs/development/python-modules/lifx-emulator-core/default.nix
index 34be27f79bbe..4df20f5f9af1 100644
--- a/pkgs/development/python-modules/lifx-emulator-core/default.nix
+++ b/pkgs/development/python-modules/lifx-emulator-core/default.nix
@@ -8,18 +8,19 @@
   pytestCheckHook,
   pyyaml,
   writableTmpDirAsHomeHook,
+  zeroconf,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "lifx-emulator-core";
-  version = "3.10.0";
+  version = "3.12.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Djelibeybi";
     repo = "lifx-emulator";
     tag = "core-v${finalAttrs.version}";
-    hash = "sha256-oP6YEiG2mYL5VuEuTZriTJlY8i1azYPylUpC/ElztlA=";
+    hash = "sha256-ppknjmEEhDgtRNv/BXOGqGYafE9BqdGzd6Esq3QRGM8=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/packages/lifx-emulator-core";
@@ -29,6 +30,7 @@ buildPythonPackage (finalAttrs: {
   dependencies = [
     pydantic
     pyyaml
+    zeroconf
   ];
 
   __darwinAllowLocalNetworking = true;
