From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] python3Packages.sacremoses: switch src to Pypi since github release missing, update homepage
Date: Mon, 15 Dec 2025 23:14:14 +0000
Message-ID: <471179.patch.f68e969c726f@nixpkgs.nixlore.dev>
In-Reply-To: <471179@nixpkgs.nixlore.dev>
References: <471179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471179/commits/f68e969c726f0af5fa0d0b69b68b7cebd8122769
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sacremoses/default.nix     | 22 +++++++++----------
 1 file changed, 10 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/sacremoses/default.nix b/pkgs/development/python-modules/sacremoses/default.nix
index 9bcfb97d989b..0c0002577169 100644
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
@@ -28,14 +30,10 @@ buildPythonPackage rec {
     joblib
   ];
 
-  nativeCheckInputs = [ pytest ];
-  # ignore tests which call to remote host
-  checkPhase = ''
-    pytest -k 'not truecase'
-  '';
+  doInstallCheck = false;
 
   meta = {
-    homepage = "https://github.com/alvations/sacremoses";
+    homepage = "https://github.com/hplt-project/sacremoses";
     description = "Python port of Moses tokenizer, truecaser and normalizer";
     mainProgram = "sacremoses";
     license = lib.licenses.lgpl21Plus;
