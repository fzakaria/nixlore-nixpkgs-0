From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.aligator: disable a known failing test
Date: Fri, 17 Apr 2026 23:40:25 +0000
Message-ID: <511037.patch.104fcdcee942@nixpkgs.nixlore.dev>
In-Reply-To: <511037@nixpkgs.nixlore.dev>
References: <511037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511037/commits/104fcdcee94232ff42dd4eea705555d903b3b2af
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aligator/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/aligator/default.nix b/pkgs/development/python-modules/aligator/default.nix
index 47c91f33ab4b..c8b92df57a36 100644
--- a/pkgs/development/python-modules/aligator/default.nix
+++ b/pkgs/development/python-modules/aligator/default.nix
@@ -7,6 +7,7 @@
 
   aligator,
 
+  ctestCheckHook,
   crocoddyl,
   pinocchio,
   python,
@@ -37,6 +38,7 @@ toPythonModule (
     ++ lib.optional buildStandalone aligator;
 
     nativeCheckInputs = [
+      ctestCheckHook
       pythonImportsCheckHook
     ];
 
@@ -45,7 +47,12 @@ toPythonModule (
       pytest
     ];
 
-    disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
+    disabledTests = [
+      # known to work in pinocchio 3, but not 4.
+      # ref https://github.com/Simple-Robotics/aligator/pull/404
+      "aligator-test-py-constrained-dynamics"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
       # SIGTRAP
       "aligator-test-py-rollout"
     ];
