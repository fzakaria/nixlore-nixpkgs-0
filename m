From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python313Packages.unstructured-inference: modernize
Date: Sat, 22 Nov 2025 22:01:08 +0000
Message-ID: <464116.patch.30e1ee47adf8@nixpkgs.nixlore.dev>
In-Reply-To: <464116@nixpkgs.nixlore.dev>
References: <464116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464116/commits/30e1ee47adf88e14c12b4fe2d71290d63afb19b2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/unstructured-inference/default.nix      | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/unstructured-inference/default.nix b/pkgs/development/python-modules/unstructured-inference/default.nix
index 3fa690c52872..1cf9f989ca2b 100644
--- a/pkgs/development/python-modules/unstructured-inference/default.nix
+++ b/pkgs/development/python-modules/unstructured-inference/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  setuptools,
   # runtime dependencies
   layoutparser,
   python-multipart,
@@ -24,7 +25,7 @@
 buildPythonPackage rec {
   pname = "unstructured-inference";
   version = "1.1.2";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Unstructured-IO";
@@ -33,7 +34,9 @@ buildPythonPackage rec {
     hash = "sha256-XoGjcF9xxqZ1fEtI+ifjwEqxNlDHdakZLo8xzFKK8ic=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     layoutparser
     python-multipart
     huggingface-hub
