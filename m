From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] python3Packages.midea-local: 15.0.0 -> 15.2.0
Date: Tue, 17 Nov 2026 16:40:22 +0000
Message-ID: <589577.patch.469c1f7101c5@nixpkgs.nixlore.dev>
In-Reply-To: <589577@nixpkgs.nixlore.dev>
References: <589577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589577/commits/469c1f7101c59b3aad2bd61b91e170c14d210242
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/midea-lan/midea-local/releases/tag/v15.2.0
---
 pkgs/development/python-modules/midea-local/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/midea-local/default.nix b/pkgs/development/python-modules/midea-local/default.nix
index 3d7f4eb395e4..55d58c836b94 100644
--- a/pkgs/development/python-modules/midea-local/default.nix
+++ b/pkgs/development/python-modules/midea-local/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "midea-local";
-  version = "15.0.0";
+  version = "15.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "midea-lan";
     repo = "midea-local";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-I192LNuG2Efxdv4JwN2bLqmSm4E5M0q4ksMwC3t3bvk=";
+    hash = "sha256-4DdprfO+sJeckTEkubfIp2OiM3Qscag4kwGv03L1U1c=";
   };
 
   postPatch = ''
@@ -48,6 +48,11 @@ buildPythonPackage (finalAttrs: {
     typing-extensions
   ];
 
+  pythonRelaxDeps = [
+    "pycryptodome"
+    "platformdirs"
+  ];
+
   nativeCheckInputs = [
     pytest-asyncio
     pytest-cov-stub
