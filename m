From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fabric: fix invoke 3 compat
Date: Tue, 03 Nov 2026 09:01:59 +0000
Message-ID: <582595.patch.746881f6f066@nixpkgs.nixlore.dev>
In-Reply-To: <582595@nixpkgs.nixlore.dev>
References: <582595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582595/commits/746881f6f066ff2e4b5e9cb148263c36eafe99c6
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/fabric/default.nix | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fabric/default.nix b/pkgs/development/python-modules/fabric/default.nix
index e56269a2a3d3..343271e7c36d 100644
--- a/pkgs/development/python-modules/fabric/default.nix
+++ b/pkgs/development/python-modules/fabric/default.nix
@@ -4,6 +4,7 @@
   decorator,
   deprecated,
   fetchFromGitHub,
+  fetchpatch,
   icecream,
   invoke,
   mock,
@@ -26,8 +27,20 @@ buildPythonPackage rec {
     hash = "sha256-GbZQ6rFKQyJZXYfe9b4j6yjKgAB0ct8AD1xYG0yGZl8=";
   };
 
+  patches = [
+    # Support invoke >= 3 (merged upstream but not released yet)
+    # https://github.com/fabric/fabric/issues/2376
+    (fetchpatch {
+      name = "invoke-3-support.patch";
+      url = "https://github.com/fabric/fabric/commit/7fa309db9dd5dac69079c1fb83b6f579555f7d53.patch";
+      hash = "sha256-HxdV1XbsytBYOHV8WqcpKMpqGRkbXD/UlmAFSrmsFTg=";
+    })
+  ];
+
   build-system = [ setuptools ];
 
+  pythonRelaxDeps = [ "invoke" ];
+
   dependencies = [
     invoke
     paramiko
@@ -76,7 +89,5 @@ buildPythonPackage rec {
     license = lib.licenses.bsd2;
     maintainers = [ ];
     mainProgram = "fab";
-    # https://github.com/fabric/fabric/issues/2376
-    broken = lib.versionAtLeast invoke.version "3";
   };
 }
