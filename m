From: "Connor Nelson" <Connor@ConnorNelson.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/18] python3Packages.angrop: 9.2.12.post3 -> 9.2.12.post3-unstable-2026-09-03
Date: Thu, 20 Aug 2026 23:03:13 +0000
Message-ID: <554851.patch.960548c07537@nixpkgs.nixlore.dev>
In-Reply-To: <554851@nixpkgs.nixlore.dev>
References: <554851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554851/commits/960548c0753729041f36599fe95090b6257ffb7e
X-GitHub-Login: ConnorNelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use the upstream angr 10 compatibility revision. Add the CLI's missing pwntools dependency and check its module import.

https://github.com/angr/angrop/pull/158

Assisted-by: OpenAI Codex (GPT-6)
---
 .../python-modules/angrop/default.nix         | 24 ++++++++++++-------
 1 file changed, 16 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/angrop/default.nix b/pkgs/development/python-modules/angrop/default.nix
index 07b71c0265d3..95751c33edab 100644
--- a/pkgs/development/python-modules/angrop/default.nix
+++ b/pkgs/development/python-modules/angrop/default.nix
@@ -3,39 +3,47 @@
   angr,
   buildPythonPackage,
   fetchFromGitHub,
+  pwntools,
   setuptools,
   tqdm,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage {
   pname = "angrop";
-  version = "9.2.12.post3";
+  version = "9.2.12.post3-unstable-2026-09-03";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "angr";
     repo = "angrop";
-    tag = "v${version}";
-    hash = "sha256-t4JjI6mWX/Us4dHcVXPAUGms8SEE6MVhteQMPi8p5Zo=";
+    rev = "e8519dc4ca294ad4cf44fd0376545c3740647330";
+    hash = "sha256-W9B0oPdLfWRfVLZ9/w/tEN9k7zeu+KtoxILe2cfLvd8=";
   };
 
   build-system = [ setuptools ];
 
   dependencies = [
     angr
+    pwntools
     tqdm
   ];
 
-  # Tests have additional requirements, e.g., angr binaries
-  # cle is executing the tests with the angr binaries already and is a requirement of angr
+  # Tests require external binary fixtures.
   doCheck = false;
 
-  pythonImportsCheck = [ "angrop" ];
+  pythonImportsCheck = [
+    "angrop"
+    "angrop.angrop_cli"
+  ];
 
   meta = {
     description = "ROP gadget finder and chain builder";
     homepage = "https://github.com/angr/angrop";
+    mainProgram = "angrop-cli";
     license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [ fab ];
+    maintainers = with lib.maintainers; [
+      connornelson
+      fab
+    ];
   };
 }
