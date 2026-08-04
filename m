From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/40] python3Packages.python-neutronclient: use stestrCheckHook
Date: Tue, 04 Aug 2026 21:31:56 +0000
Message-ID: <549305.patch.457e2aceae7b@nixpkgs.nixlore.dev>
In-Reply-To: <549305@nixpkgs.nixlore.dev>
References: <549305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549305/commits/457e2aceae7b065399822fa8e141102f3eb8c964
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-neutronclient/default.nix  | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/python-neutronclient/default.nix b/pkgs/development/python-modules/python-neutronclient/default.nix
index 80fec3f47fd8..76bdb5b8c4c3 100644
--- a/pkgs/development/python-modules/python-neutronclient/default.nix
+++ b/pkgs/development/python-modules/python-neutronclient/default.nix
@@ -24,7 +24,7 @@
   osprofiler,
   python-openstackclient,
   requests-mock,
-  stestr,
+  stestrCheckHook,
   testtools,
   testscenarios,
   tempest,
@@ -71,20 +71,12 @@ buildPythonPackage rec {
     osprofiler
     python-openstackclient
     requests-mock
-    stestr
+    stestrCheckHook
     testtools
     testscenarios
     tempest
   ];
 
-  checkPhase = ''
-    runHook preCheck
-
-    stestr run
-
-    runHook postCheck
-  '';
-
   pythonImportsCheck = [ "neutronclient" ];
 
   meta = {
