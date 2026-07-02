From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.sharedmem: modernize
Date: Thu, 02 Jul 2026 07:20:54 +0000
Message-ID: <537709.patch.99d785c2f481@nixpkgs.nixlore.dev>
In-Reply-To: <537709@nixpkgs.nixlore.dev>
References: <537709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537709/commits/99d785c2f4816d18e5f934a17b9906eec173e75a
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sharedmem/default.nix            | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/sharedmem/default.nix b/pkgs/development/python-modules/sharedmem/default.nix
index 8a108b52da76..277b0c47a0ca 100644
--- a/pkgs/development/python-modules/sharedmem/default.nix
+++ b/pkgs/development/python-modules/sharedmem/default.nix
@@ -6,25 +6,28 @@
   numpy,
 }:
 
-buildPythonPackage rec {
-
+buildPythonPackage (finalAttrs: {
   pname = "sharedmem";
   version = "0.3.8";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchPypi {
-    inherit pname version;
-    sha256 = "c654a6bee2e2f35c82e6cc8b6c262fcabd378f5ba11ac9ef71530f8dabb8e2f7";
+    inherit (finalAttrs) pname version;
+    hash = "sha256-xlSmvuLi81yC5syLbCYvyr03j1uhGsnvcVMPjau44vc=";
   };
 
   build-system = [ setuptools ];
 
   dependencies = [ numpy ];
 
+  pythonImportsCheck = [ "sharedmem" ];
+
   meta = {
     homepage = "http://rainwoodman.github.io/sharedmem/";
     description = "Easier parallel programming on shared memory computers";
     maintainers = with lib.maintainers; [ edwtjo ];
     license = lib.licenses.gpl3;
   };
-}
+})
