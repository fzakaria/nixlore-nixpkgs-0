From: "Connor Nelson" <Connor@ConnorNelson.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.angr: 10.0.4 -> 10.0.5
Date: Tue, 03 Nov 2026 19:02:00 +0000
Message-ID: <582795.patch.6c59f6f0612f@nixpkgs.nixlore.dev>
In-Reply-To: <582795@nixpkgs.nixlore.dev>
References: <582795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582795/commits/6c59f6f0612f3c43f3ef6bfadc383e079dcd2091
X-GitHub-Login: ConnorNelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Refresh the Cargo vendor hash and relax the pycparser and pypcode
constraints for nixpkgs. The pypcode relaxation also allows 4.1.0.

https://github.com/angr/angr/compare/v10.0.4...v10.0.5

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/development/python-modules/angr/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/angr/default.nix b/pkgs/development/python-modules/angr/default.nix
index 8f328ee8f773..3caa939efabd 100644
--- a/pkgs/development/python-modules/angr/default.nix
+++ b/pkgs/development/python-modules/angr/default.nix
@@ -48,7 +48,7 @@
 buildPythonPackage (finalAttrs: {
   pname = "angr";
   # Keep angr-management, angr, archinfo, cle, and pyvex in sync.
-  version = "10.0.4";
+  version = "10.0.5";
   pyproject = true;
 
   disabled = pythonOlder "3.12";
@@ -57,17 +57,19 @@ buildPythonPackage (finalAttrs: {
     owner = "angr";
     repo = "angr";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7XPOH5kGpSychDk17jBz7jK7nv9zRsy+dPWaCYCNx50=";
+    hash = "sha256-memxffALYmcDNm1MgzgBom+5FNFKI4ympOJvY/NsHAg=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) src pname version;
-    hash = "sha256-kVDd3sXTyGZPPXg5rFZZqfC3UNqq6AxxHoZdhzMBKyo=";
+    hash = "sha256-rlztS1GC5GCBHdr9VaeGNOp5ni0qcA8ot1RSJlXFuMI=";
   };
 
   pythonRelaxDeps = [
     "cxxheaderparser"
     "lmdb"
+    "pycparser"
+    "pypcode"
     "z3-solver"
   ];
 
