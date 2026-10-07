From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] python3Packages.aiolibrenms: 0.0.3 -> 0.0.4
Date: Wed, 07 Oct 2026 16:29:12 +0000
Message-ID: <571402.patch.5bf23428af9e@nixpkgs.nixlore.dev>
In-Reply-To: <571402@nixpkgs.nixlore.dev>
References: <571402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571402/commits/5bf23428af9e963158e6b2cb4ee9ce3125e5349a
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mib1185/aiolibrenms/releases/tag/v0.0.4
---
 .../python-modules/aiolibrenms/default.nix          | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/aiolibrenms/default.nix b/pkgs/development/python-modules/aiolibrenms/default.nix
index f535b451690a..624a34537a6d 100644
--- a/pkgs/development/python-modules/aiolibrenms/default.nix
+++ b/pkgs/development/python-modules/aiolibrenms/default.nix
@@ -8,21 +8,26 @@
   pytest-asyncio,
   pytestCheckHook,
   setuptools,
-  syrupy,
+  syrupy_6,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "aiolibrenms";
-  version = "0.0.3";
+  version = "0.0.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mib1185";
     repo = "aiolibrenms";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mfOLB2br4RZHl4ky1vZDcSmh6szzDKvnGawHMpxWihg=";
+    hash = "sha256-2f52QmCcwk5VX7+Wy21agNmkyjQ94jAs8P5v0n/DAHE=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "setuptools==84.0.0" setuptools
+  '';
+
   build-system = [ setuptools ];
 
   dependencies = [
@@ -34,7 +39,7 @@ buildPythonPackage (finalAttrs: {
     aiointercept
     pytest-asyncio
     pytestCheckHook
-    syrupy
+    syrupy_6
   ];
 
   pythonImportsCheck = [ "aiolibrenms" ];
