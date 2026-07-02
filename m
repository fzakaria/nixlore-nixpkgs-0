From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.fastmri: add missing test dependency
Date: Thu, 02 Jul 2026 08:01:41 +0000
Message-ID: <537715.patch.df9b11b953eb@nixpkgs.nixlore.dev>
In-Reply-To: <537715@nixpkgs.nixlore.dev>
References: <537715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537715/commits/df9b11b953eb7b28fad63ec081fe0eff21ae03ee
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fastmri/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/fastmri/default.nix b/pkgs/development/python-modules/fastmri/default.nix
index 57399a6146f2..e2e7405041e0 100644
--- a/pkgs/development/python-modules/fastmri/default.nix
+++ b/pkgs/development/python-modules/fastmri/default.nix
@@ -22,6 +22,7 @@
 
   # tests
   pytestCheckHook,
+  requests,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -66,7 +67,10 @@ buildPythonPackage (finalAttrs: {
     pandas
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytestCheckHook
+    requests
+  ];
 
   disabledTests = lib.optionals (pythonAtLeast "3.14") [
     # AttributeError: '...' object has no attribute '__annotations__'.
