From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/29] python3Packages.onnxslim: move src to pypi
Date: Sun, 14 Dec 2025 16:01:02 +0000
Message-ID: <470777.patch.400588dd5872@nixpkgs.nixlore.dev>
In-Reply-To: <470777@nixpkgs.nixlore.dev>
References: <470777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470777/commits/400588dd5872a1d6265bce87ed0db19ea02d75f6
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/onnxslim/default.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/onnxslim/default.nix b/pkgs/development/python-modules/onnxslim/default.nix
index 3a05d26fff97..f972d4b5321c 100644
--- a/pkgs/development/python-modules/onnxslim/default.nix
+++ b/pkgs/development/python-modules/onnxslim/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitHub,
+  fetchPypi,
 
   # build-system
   setuptools,
@@ -18,11 +18,12 @@ buildPythonPackage rec {
   version = "0.1.78";
   pyproject = true;
 
-  src = fetchFromGitHub {
-    owner = "inisis";
-    repo = "OnnxSlim";
-    tag = "v${version}";
-    hash = "sha256-xLT00z9zeO4o5JN9W+5AfpANjc2+qAtFNnncLJptCoA=";
+  # moving to pypi due to missing github release
+  # move back to github when upgrading
+  src = fetchPypi {
+    inherit version;
+    pname = "onnxslim";
+    hash = "sha256-uOGdOyOKbB0/CdEhBjrS4BbtfIUjZkiwHOKAtSV56is=";
   };
 
   build-system = [
