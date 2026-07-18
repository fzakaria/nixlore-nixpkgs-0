From: "f0x" <f0x@cthu.lu>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_rivalcfg:_4.15.0_=E2=86=92_4.17.0?=
Date: Sat, 18 Jul 2026 17:56:03 +0000
Message-ID: <543285.patch.4643de136503@nixpkgs.nixlore.dev>
In-Reply-To: <543285@nixpkgs.nixlore.dev>
References: <543285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543285/commits/4643de1365037be5ed44eb406ad1a392e3d0a0cc
X-GitHub-Login: f0x52
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mirror upstream change to flit build-system, removed now unused setuptools/pkg_resources runtime dependency.
Tests are still broken, so left doCheck = false.
https://github.com/flozz/rivalcfg/releases/tag/v4.17.0
---
 pkgs/by-name/ri/rivalcfg/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ri/rivalcfg/package.nix b/pkgs/by-name/ri/rivalcfg/package.nix
index dd926f41af52..c9d3c7357b94 100644
--- a/pkgs/by-name/ri/rivalcfg/package.nix
+++ b/pkgs/by-name/ri/rivalcfg/package.nix
@@ -6,21 +6,20 @@
 
 python3Packages.buildPythonPackage rec {
   pname = "rivalcfg";
-  version = "4.15.0";
+  version = "4.17.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "flozz";
     repo = "rivalcfg";
     tag = "v${version}";
-    sha256 = "sha256-UqVogJLv+sNhAxdMjBEvhBQw6LU+QUq1IekvWpeeMqk=";
+    sha256 = "sha256-MUbt8beVG6UjpLFqxGC8nTaSswvHN3PJ/jE28BBL8bs=";
   };
 
-  build-system = with python3Packages; [ setuptools ];
+  build-system = with python3Packages; [ flit-core ];
 
   dependencies = with python3Packages; [
     hidapi
-    setuptools # pkg_resources is imported during runtime
   ];
 
   nativeCheckInputs = with python3Packages; [
