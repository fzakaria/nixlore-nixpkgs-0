From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.opencc: 1.2.0 -> 1.4.1
Date: Wed, 22 Jul 2026 19:10:13 +0000
Message-ID: <544648.patch.61ff3c44f132@nixpkgs.nixlore.dev>
In-Reply-To: <544648@nixpkgs.nixlore.dev>
References: <544648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544648/commits/61ff3c44f132ecb9df41d8c0b51d489a57c723c2
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/opencc/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/opencc/default.nix b/pkgs/development/python-modules/opencc/default.nix
index 83e1f7eb129a..321a55b84727 100644
--- a/pkgs/development/python-modules/opencc/default.nix
+++ b/pkgs/development/python-modules/opencc/default.nix
@@ -9,21 +9,22 @@
 
 buildPythonPackage rec {
   pname = "opencc";
-  version = "1.2.0";
-  format = "setuptools";
+  version = "1.4.1";
+  pyproject = true;
 
   src = fetchPypi {
     pname = "opencc";
     inherit version;
-    hash = "sha256-K7kTx+04hGaybTivTIxLtBndtQMjXQcPDuGySZjvi8o=";
+    hash = "sha256-osWCFWJqxRMcXbJ3dmZ41VL8KW6eApnvGDy2fBp/MOc=";
   };
 
-  nativeBuildInputs = [
-    cmake
+  build-system = [
     setuptools
     wheel
   ];
 
+  nativeBuildInputs = [ cmake ];
+
   dontUseCmakeConfigure = true;
 
   pythonImportsCheck = [
