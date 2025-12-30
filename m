From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.asyncssh: modernize
Date: Tue, 30 Dec 2025 21:00:55 +0000
Message-ID: <475411.patch.31d67e0205be@nixpkgs.nixlore.dev>
In-Reply-To: <475411@nixpkgs.nixlore.dev>
References: <475411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475411/commits/31d67e0205bedfb6940124b0f8585c37f11c4e59
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/asyncssh/default.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/asyncssh/default.nix b/pkgs/development/python-modules/asyncssh/default.nix
index f524ccbe2e05..5cbfd62ec949 100644
--- a/pkgs/development/python-modules/asyncssh/default.nix
+++ b/pkgs/development/python-modules/asyncssh/default.nix
@@ -14,20 +14,17 @@
   pyopenssl,
   pytestCheckHook,
   python-pkcs11,
-  pythonOlder,
   setuptools,
   typing-extensions,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "asyncssh";
   version = "2.22.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
-    inherit pname version;
+    inherit (finalAttrs) pname version;
     hash = "sha256-w85ysBvk+XtA5ihE3ThCJ+X/WkAaN5MAfEL4alyOtTc=";
   };
 
@@ -57,7 +54,7 @@ buildPythonPackage rec {
     openssl
     pytestCheckHook
   ]
-  ++ lib.concatAttrValues optional-dependencies;
+  ++ lib.flatten (builtins.attrValues finalAttrs.passthru.optional-dependencies);
 
   patches = [
     # Reverts https://github.com/ronf/asyncssh/commit/4b3dec994b3aa821dba4db507030b569c3a32730
@@ -90,11 +87,11 @@ buildPythonPackage rec {
   meta = {
     description = "Asynchronous SSHv2 Python client and server library";
     homepage = "https://asyncssh.readthedocs.io/";
-    changelog = "https://github.com/ronf/asyncssh/blob/v${version}/docs/changes.rst";
+    changelog = "https://github.com/ronf/asyncssh/blob/v${finalAttrs.version}/docs/changes.rst";
     license = with lib.licenses; [
       epl20 # or
       gpl2Plus
     ];
     maintainers = [ ];
   };
-}
+})
