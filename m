From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/40] python3Packages.oslo-serialization: use stestrCheckHook
Date: Tue, 04 Aug 2026 21:31:45 +0000
Message-ID: <549305.patch.79b2b000a4c5@nixpkgs.nixlore.dev>
In-Reply-To: <549305@nixpkgs.nixlore.dev>
References: <549305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549305/commits/79b2b000a4c509e7b4c820a1fd233ea49e9935d9
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/oslo-serialization/default.nix      | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/oslo-serialization/default.nix b/pkgs/development/python-modules/oslo-serialization/default.nix
index 13e881408051..16972f780318 100644
--- a/pkgs/development/python-modules/oslo-serialization/default.nix
+++ b/pkgs/development/python-modules/oslo-serialization/default.nix
@@ -7,7 +7,7 @@
   oslotest,
   pbr,
   setuptools,
-  stestr,
+  stestrCheckHook,
 }:
 
 buildPythonPackage rec {
@@ -33,15 +33,9 @@ buildPythonPackage rec {
 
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
   pythonImportsCheck = [ "oslo_serialization" ];
 
   meta = {
