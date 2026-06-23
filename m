From: "Gerhard Schwanzer" <geri@sdf.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pylru: 1.2.1 -> 1.3.1
Date: Tue, 23 Jun 2026 17:51:59 +0000
Message-ID: <534681.patch.9a5a35786806@nixpkgs.nixlore.dev>
In-Reply-To: <534681@nixpkgs.nixlore.dev>
References: <534681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534681/commits/9a5a35786806e3f496014674153335191cd28348
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update the package metadata for the upstream license change to MIT.

Supersedes #502857.

Assisted-by: pi coding agent / Mika (OpenAI GPT-5.5)
---
 .../python-modules/pylru/default.nix          | 20 +++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pylru/default.nix b/pkgs/development/python-modules/pylru/default.nix
index 65eaa41565a2..44e2d687c3c3 100644
--- a/pkgs/development/python-modules/pylru/default.nix
+++ b/pkgs/development/python-modules/pylru/default.nix
@@ -2,29 +2,37 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "pylru";
-  version = "1.2.1";
-  format = "setuptools";
+  version = "1.3.1";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jlhutch";
     repo = "pylru";
     rev = "v${version}";
-    hash = "sha256-dTYiD+/zt0ZSP+sefYyeD87To1nRXyoFodlBg8pm1YE=";
+    hash = "sha256-3qycUYmnLGiuNsrBOCL/QiRkrPVikaRqVBmQFURDGKs=";
   };
 
-  # Check with the next release if tests are ready
-  doCheck = false;
+  build-system = [ setuptools ];
+
+  checkPhase = ''
+    runHook preCheck
+
+    python test.py
+
+    runHook postCheck
+  '';
 
   pythonImportsCheck = [ "pylru" ];
 
   meta = {
     description = "Least recently used (LRU) cache implementation";
     homepage = "https://github.com/jlhutch/pylru";
-    license = lib.licenses.gpl2Only;
+    license = lib.licenses.mit;
     maintainers = [ ];
   };
 }
