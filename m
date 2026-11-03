From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fabric: fix compatibility with invoke 3
Date: Tue, 03 Nov 2026 08:58:01 +0000
Message-ID: <582594.patch.6714be008923@nixpkgs.nixlore.dev>
In-Reply-To: <582594@nixpkgs.nixlore.dev>
References: <582594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582594/commits/6714be00892301272a2d11fb21f5233695f5c3b5
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

invoke was updated to 3.0.3 in c1aaa60ea5f4, which broke fabric's
fab task execution (ConnectionCall.make_context() got an unexpected
keyword argument 'core_parse_result'). Upstream has fixed this only on
main (the unreleased 4.x line) and pinned 3.x to invoke<3.

Apply the upstream fix (fabric/fabric@7fa309db) to 3.2.3 instead of
tracking main, and relax the invoke constraint.

Fixes #575989.

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/development/python-modules/fabric/default.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fabric/default.nix b/pkgs/development/python-modules/fabric/default.nix
index e56269a2a3d3..4cf620ee8194 100644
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
@@ -26,6 +27,17 @@ buildPythonPackage rec {
     hash = "sha256-GbZQ6rFKQyJZXYfe9b4j6yjKgAB0ct8AD1xYG0yGZl8=";
   };
 
+  patches = [
+    # Support invoke >= 3, only on main (4.x) upstream.
+    # https://github.com/fabric/fabric/issues/2376
+    (fetchpatch {
+      url = "https://github.com/fabric/fabric/commit/7fa309db9dd5dac69079c1fb83b6f579555f7d53.patch";
+      hash = "sha256-HxdV1XbsytBYOHV8WqcpKMpqGRkbXD/UlmAFSrmsFTg=";
+    })
+  ];
+
+  pythonRelaxDeps = [ "invoke" ];
+
   build-system = [ setuptools ];
 
   dependencies = [
@@ -76,7 +88,5 @@ buildPythonPackage rec {
     license = lib.licenses.bsd2;
     maintainers = [ ];
     mainProgram = "fab";
-    # https://github.com/fabric/fabric/issues/2376
-    broken = lib.versionAtLeast invoke.version "3";
   };
 }
