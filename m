From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/40] python3Packages.oslo-context: use stestrCheckHook
Date: Tue, 04 Aug 2026 21:31:41 +0000
Message-ID: <549305.patch.f1402c4129e3@nixpkgs.nixlore.dev>
In-Reply-To: <549305@nixpkgs.nixlore.dev>
References: <549305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549305/commits/f1402c4129e3365bc5babb01218586c87dbe4352
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/oslo-context/default.nix            | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/oslo-context/default.nix b/pkgs/development/python-modules/oslo-context/default.nix
index 1ac3689b2f6a..69a17c1388c7 100644
--- a/pkgs/development/python-modules/oslo-context/default.nix
+++ b/pkgs/development/python-modules/oslo-context/default.nix
@@ -3,9 +3,9 @@
   buildPythonPackage,
   fetchPypi,
   oslotest,
-  stestr,
   pbr,
   setuptools,
+  stestrCheckHook,
   typing-extensions,
 }:
 
@@ -35,15 +35,9 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     oslotest
-    stestr
+    stestrCheckHook
   ];
 
-  checkPhase = ''
-    runHook preCheck
-    stestr run
-    runHook postCheck
-  '';
-
   pythonImportsCheck = [ "oslo_context" ];
 
   meta = {
