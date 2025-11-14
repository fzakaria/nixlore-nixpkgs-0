From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.avea: 1.5.2 -> 1.6.1
Date: Fri, 14 Nov 2025 18:16:37 +0000
Message-ID: <461662.patch.cd17914b5a4e@nixpkgs.nixlore.dev>
In-Reply-To: <461662@nixpkgs.nixlore.dev>
References: <461662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461662/commits/cd17914b5a4ef9fbd7bd74d86ff0ae073b1a0bbe
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/k0rventen/avea/compare/v1.5.2...v1.6.1

Changelog: https://github.com/k0rventen/avea/releases/tag/v1.6.1
---
 .../python-modules/avea/default.nix           | 25 +++++++++++++------
 1 file changed, 17 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/avea/default.nix b/pkgs/development/python-modules/avea/default.nix
index a03f7ae97247..571bd438e04f 100644
--- a/pkgs/development/python-modules/avea/default.nix
+++ b/pkgs/development/python-modules/avea/default.nix
@@ -1,32 +1,41 @@
 {
   lib,
+  bleak-retry-connector,
+  bleak,
   buildPythonPackage,
   fetchFromGitHub,
-  bluepy,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "avea";
-  version = "1.5.2";
-  format = "setuptools";
+  version = "1.6.1";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "k0rventen";
     repo = "avea";
-    rev = "v${version}";
-    sha256 = "1dirf0zdf4hb941w1dvh97vsvcy4h3w9r8jwdgr1ggmhdf9kfx4v";
+    tag = "v${version}";
+    hash = "sha256-IfD74nsuHYBrwXebpRE9tzPIwp+i3jdZjh49gz8NRz4=";
   };
 
-  propagatedBuildInputs = [ bluepy ];
+  build-system = [ setuptools ];
 
-  # no tests are present
+  dependencies = [
+    bleak
+    bleak-retry-connector
+  ];
+
+  # Module has no tests
   doCheck = false;
+
   pythonImportsCheck = [ "avea" ];
 
   meta = with lib; {
     description = "Python module for interacting with Elgato's Avea bulb";
     homepage = "https://github.com/k0rventen/avea";
-    license = with licenses; [ mit ];
+    changelog = "https://github.com/k0rventen/avea/releases/tag/${src.tag}";
+    license = licenses.mit;
     maintainers = with maintainers; [ fab ];
   };
 }
