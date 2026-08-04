From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/40] python3Packages.oslo-metrics: use stestrCheckHook
Date: Tue, 04 Aug 2026 21:31:44 +0000
Message-ID: <549305.patch.491ad1d3d0f7@nixpkgs.nixlore.dev>
In-Reply-To: <549305@nixpkgs.nixlore.dev>
References: <549305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549305/commits/491ad1d3d0f726aab0b588f1c13e4763e87179d4
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/oslo-metrics/default.nix            | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/oslo-metrics/default.nix b/pkgs/development/python-modules/oslo-metrics/default.nix
index a4f266cac69f..54080539e049 100644
--- a/pkgs/development/python-modules/oslo-metrics/default.nix
+++ b/pkgs/development/python-modules/oslo-metrics/default.nix
@@ -14,7 +14,7 @@
 
   # tests
   oslotest,
-  stestr,
+  stestrCheckHook,
 }:
 
 buildPythonPackage rec {
@@ -44,15 +44,9 @@ buildPythonPackage rec {
 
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
   pythonImportsCheck = [ "oslo_metrics" ];
 
   meta = {
