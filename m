From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/29] python3Packages.sacremoses: switch src to Pypi since github release missing
Date: Sun, 14 Dec 2025 16:01:17 +0000
Message-ID: <470777.patch.5f09744a7119@nixpkgs.nixlore.dev>
In-Reply-To: <470777@nixpkgs.nixlore.dev>
References: <470777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470777/commits/5f09744a7119cfe79d7f0a14fd6090cac50aa91f
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sacremoses/default.nix     | 20 +++++++++----------
 1 file changed, 9 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/sacremoses/default.nix b/pkgs/development/python-modules/sacremoses/default.nix
index 9bcfb97d989b..49bbcc3c1ab0 100644
--- a/pkgs/development/python-modules/sacremoses/default.nix
+++ b/pkgs/development/python-modules/sacremoses/default.nix
@@ -1,7 +1,7 @@
 {
   buildPythonPackage,
   lib,
-  fetchFromGitHub,
+  fetchPypi,
   click,
   six,
   tqdm,
@@ -14,11 +14,13 @@ buildPythonPackage rec {
   version = "0.0.35";
   format = "setuptools";
 
-  src = fetchFromGitHub {
-    owner = "alvations";
-    repo = "sacremoses";
-    rev = version;
-    sha256 = "1gzr56w8yx82mn08wax5m0xyg15ym4ri5l80gmagp8r53443j770";
+  # pypi does not include tests
+  # new source is https://github.com/hplt-project/sacremoses
+  # but lacks release 0.0.35
+  src = fetchPypi {
+    inherit version;
+    pname = "sacremoses";
+    hash = "sha256-HoTalcvb/Iu8FIwP61pHN8XZdXBxt56MESnkSUEOQQo=";
   };
 
   propagatedBuildInputs = [
@@ -28,11 +30,7 @@ buildPythonPackage rec {
     joblib
   ];
 
-  nativeCheckInputs = [ pytest ];
-  # ignore tests which call to remote host
-  checkPhase = ''
-    pytest -k 'not truecase'
-  '';
+  doInstallCheck = false;
 
   meta = {
     homepage = "https://github.com/alvations/sacremoses";
