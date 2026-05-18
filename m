From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sipyco: add openssl to nativeCheckInputs
Date: Mon, 18 May 2026 10:38:05 +0000
Message-ID: <521523.patch.fc4b2ce5a342@nixpkgs.nixlore.dev>
In-Reply-To: <521523@nixpkgs.nixlore.dev>
References: <521523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521523/commits/fc4b2ce5a342f942f3591a709b2ace789e09703c
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sipyco/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/sipyco/default.nix b/pkgs/development/python-modules/sipyco/default.nix
index 1f1e23f24d23..88b19a6e2679 100644
--- a/pkgs/development/python-modules/sipyco/default.nix
+++ b/pkgs/development/python-modules/sipyco/default.nix
@@ -5,6 +5,7 @@
   setuptools,
   pytestCheckHook,
   numpy,
+  openssl,
 }:
 
 buildPythonPackage rec {
@@ -23,7 +24,10 @@ buildPythonPackage rec {
 
   dependencies = [ numpy ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    openssl
+    pytestCheckHook
+  ];
 
   pythonImportsCheck = [ "sipyco" ];
 
