From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.types-aiobotocore: 3.0.0 -> 3.1.0
Date: Wed, 07 Jan 2026 11:09:18 +0000
Message-ID: <477703.patch.b011e0a30e96@nixpkgs.nixlore.dev>
In-Reply-To: <477703@nixpkgs.nixlore.dev>
References: <477703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477703/commits/b011e0a30e96855c5b0f97f08b483157a5abc3e0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../types-aiobotocore/default.nix             | 28 +++++++++++++++----
 1 file changed, 23 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/types-aiobotocore/default.nix b/pkgs/development/python-modules/types-aiobotocore/default.nix
index b1faaa7fba86..d37323a537fa 100644
--- a/pkgs/development/python-modules/types-aiobotocore/default.nix
+++ b/pkgs/development/python-modules/types-aiobotocore/default.nix
@@ -10,6 +10,7 @@
   types-aiobotocore-account,
   types-aiobotocore-acm-pca,
   types-aiobotocore-acm,
+  types-aiobotocore-aiops,
   types-aiobotocore-alexaforbusiness,
   types-aiobotocore-amp,
   types-aiobotocore-amplify,
@@ -66,6 +67,7 @@
   types-aiobotocore-codebuild,
   types-aiobotocore-codecatalyst,
   types-aiobotocore-codecommit,
+  types-aiobotocore-codeconnections,
   types-aiobotocore-codedeploy,
   types-aiobotocore-codeguru-reviewer,
   types-aiobotocore-codeguru-security,
@@ -136,6 +138,7 @@
   types-aiobotocore-forecast,
   types-aiobotocore-forecastquery,
   types-aiobotocore-frauddetector,
+  types-aiobotocore-freetier,
   types-aiobotocore-fsx,
   types-aiobotocore-gamelift,
   types-aiobotocore-gamesparks,
@@ -240,6 +243,7 @@
   types-aiobotocore-neptune,
   types-aiobotocore-network-firewall,
   types-aiobotocore-networkmanager,
+  types-aiobotocore-networkmonitor,
   types-aiobotocore-nimble,
   types-aiobotocore-oam,
   types-aiobotocore-omics,
@@ -266,6 +270,9 @@
   types-aiobotocore-pricing,
   types-aiobotocore-privatenetworks,
   types-aiobotocore-proton,
+  types-aiobotocore-qapps,
+  types-aiobotocore-qbusiness,
+  types-aiobotocore-qconnect,
   types-aiobotocore-qldb-session,
   types-aiobotocore-qldb,
   types-aiobotocore-quicksight,
@@ -362,15 +369,15 @@
   typing-extensions,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "types-aiobotocore";
-  version = "3.0.0";
+  version = "3.1.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "types_aiobotocore";
-    inherit version;
-    hash = "sha256-i5mMof92tnZ72hgKk7C1D8j24V5HzcmYZ6XvRMnXM1Q=";
+    inherit (finalAttrs) version;
+    hash = "sha256-nDbZ0pBEtCRleQD6mejAWPc9WnVek9IeS76w7qjxk5I=";
   };
 
   build-system = [ setuptools ];
@@ -389,12 +396,14 @@ buildPythonPackage rec {
       aiobotocore
       botocore
     ];
+    aiops = [ types-aiobotocore-aiops ];
     alexaforbusiness = [ types-aiobotocore-alexaforbusiness ];
     all = [
       types-aiobotocore-accessanalyzer
       types-aiobotocore-account
       types-aiobotocore-acm
       types-aiobotocore-acm-pca
+      types-aiobotocore-aiops
       types-aiobotocore-alexaforbusiness
       types-aiobotocore-amp
       types-aiobotocore-amplify
@@ -451,6 +460,7 @@ buildPythonPackage rec {
       types-aiobotocore-codebuild
       types-aiobotocore-codecatalyst
       types-aiobotocore-codecommit
+      types-aiobotocore-codeconnections
       types-aiobotocore-codedeploy
       types-aiobotocore-codeguru-reviewer
       types-aiobotocore-codeguru-security
@@ -521,6 +531,7 @@ buildPythonPackage rec {
       types-aiobotocore-forecast
       types-aiobotocore-forecastquery
       types-aiobotocore-frauddetector
+      types-aiobotocore-freetier
       types-aiobotocore-fsx
       types-aiobotocore-gamelift
       types-aiobotocore-gamesparks
@@ -625,6 +636,7 @@ buildPythonPackage rec {
       types-aiobotocore-neptune
       types-aiobotocore-network-firewall
       types-aiobotocore-networkmanager
+      types-aiobotocore-networkmonitor
       types-aiobotocore-nimble
       types-aiobotocore-oam
       types-aiobotocore-omics
@@ -651,6 +663,9 @@ buildPythonPackage rec {
       types-aiobotocore-pricing
       types-aiobotocore-privatenetworks
       types-aiobotocore-proton
+      types-aiobotocore-qapps
+      types-aiobotocore-qbusiness
+      types-aiobotocore-qconnect
       types-aiobotocore-qldb
       types-aiobotocore-qldb-session
       types-aiobotocore-quicksight
@@ -800,6 +815,7 @@ buildPythonPackage rec {
     codebuild = [ types-aiobotocore-codebuild ];
     codecatalyst = [ types-aiobotocore-codecatalyst ];
     codecommit = [ types-aiobotocore-codecommit ];
+    codeconnections = [ types-aiobotocore-codeconnections ];
     codedeploy = [ types-aiobotocore-codedeploy ];
     codeguru-reviewer = [ types-aiobotocore-codeguru-reviewer ];
     codeguru-security = [ types-aiobotocore-codeguru-security ];
@@ -879,6 +895,7 @@ buildPythonPackage rec {
     forecast = [ types-aiobotocore-forecast ];
     forecastquery = [ types-aiobotocore-forecastquery ];
     frauddetector = [ types-aiobotocore-frauddetector ];
+    freetier = [types-aiobotocore-freetier];
     fsx = [ types-aiobotocore-fsx ];
     gamelift = [ types-aiobotocore-gamelift ];
     gamesparks = [ types-aiobotocore-gamesparks ];
@@ -983,6 +1000,7 @@ buildPythonPackage rec {
     neptune = [ types-aiobotocore-neptune ];
     network-firewall = [ types-aiobotocore-network-firewall ];
     networkmanager = [ types-aiobotocore-networkmanager ];
+    networkmonitor = [ types-aiobotocore-networkmonitor ];
     nimble = [ types-aiobotocore-nimble ];
     oam = [ types-aiobotocore-oam ];
     omics = [ types-aiobotocore-omics ];
@@ -1113,4 +1131,4 @@ buildPythonPackage rec {
     license = lib.licenses.mit;
     maintainers = [ ];
   };
-}
+})
