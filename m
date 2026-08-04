From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/40] python3Packages.python-octaviaclient: use stestrCheckHook
Date: Tue, 04 Aug 2026 21:31:57 +0000
Message-ID: <549305.patch.beaac0e75342@nixpkgs.nixlore.dev>
In-Reply-To: <549305@nixpkgs.nixlore.dev>
References: <549305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549305/commits/beaac0e753423bb54581eb644c7f58e874428b81
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-octaviaclient/tests.nix    | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/python-octaviaclient/tests.nix b/pkgs/development/python-modules/python-octaviaclient/tests.nix
index 10499d53e417..d055a6fd70e2 100644
--- a/pkgs/development/python-modules/python-octaviaclient/tests.nix
+++ b/pkgs/development/python-modules/python-octaviaclient/tests.nix
@@ -9,7 +9,7 @@
   pygments,
   python-subunit,
   oslotest,
-  stestr,
+  stestrCheckHook,
   testscenarios,
 }:
 
@@ -31,15 +31,7 @@ buildPythonPackage {
     pygments
     python-subunit
     oslotest
-    stestr
+    stestrCheckHook
     testscenarios
   ];
-
-  checkPhase = ''
-    runHook preCheck
-
-    stestr run
-
-    runHook postCheck
-  '';
 }
