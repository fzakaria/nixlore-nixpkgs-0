From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/40] python3Packages.os-client-config: use stestrCheckHook
Date: Tue, 04 Aug 2026 21:31:38 +0000
Message-ID: <549305.patch.6d777c41e92b@nixpkgs.nixlore.dev>
In-Reply-To: <549305@nixpkgs.nixlore.dev>
References: <549305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549305/commits/6d777c41e92b0416412b357efdd44798502dc5db
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/os-client-config/default.nix      | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/os-client-config/default.nix b/pkgs/development/python-modules/os-client-config/default.nix
index 21ac2f3c9fa7..5b6b590564fa 100644
--- a/pkgs/development/python-modules/os-client-config/default.nix
+++ b/pkgs/development/python-modules/os-client-config/default.nix
@@ -10,7 +10,7 @@
   pbr,
   python-glanceclient,
   setuptools,
-  stestr,
+  stestrCheckHook,
   python-subunit,
   testscenarios,
   testtools,
@@ -51,19 +51,11 @@ buildPythonPackage rec {
     jsonschema
     python-subunit
     oslotest
-    stestr
+    stestrCheckHook
     testscenarios
     testtools
   ];
 
-  checkPhase = ''
-    runHook preCheck
-
-    stestr run
-
-    runHook postCheck
-  '';
-
   pythonImportsCheck = [ "os_client_config" ];
 
   meta = {
