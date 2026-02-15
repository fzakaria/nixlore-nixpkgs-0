From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pygments-better-html: 0.1.5 -> 0.1.6
Date: Sun, 15 Feb 2026 00:03:07 +0000
Message-ID: <490536.patch.19973e53011e@nixpkgs.nixlore.dev>
In-Reply-To: <490536@nixpkgs.nixlore.dev>
References: <490536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490536/commits/19973e53011e16180ef036f576277b45efdf9b2a
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Kwpolska/pygments_better_html/blob/v0.1.6/CHANGELOG.md
---
 .../pygments-better-html/default.nix          | 30 +++++++++++--------
 1 file changed, 18 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/pygments-better-html/default.nix b/pkgs/development/python-modules/pygments-better-html/default.nix
index d58dabf269a1..4656b8a28168 100644
--- a/pkgs/development/python-modules/pygments-better-html/default.nix
+++ b/pkgs/development/python-modules/pygments-better-html/default.nix
@@ -1,35 +1,41 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
-  setuptools,
+  fetchFromGitHub,
+  flit-core,
   pygments,
+  python,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pygments-better-html";
-  version = "0.1.5";
+  version = "0.1.6";
   pyproject = true;
 
-  src = fetchPypi {
-    pname = "pygments_better_html";
-    inherit version;
-    hash = "sha256-SLAe5ubIGEchUNoHCct6CWisBja3WNEfpE48v9CTzPQ=";
+  src = fetchFromGitHub {
+    owner = "Kwpolska";
+    repo = "pygments_better_html";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-7vX/xm1lb89YLuDJmgdDCg+/UHinQAchi8OaF9TXRJA=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [ flit-core ];
 
   dependencies = [ pygments ];
 
-  # has no tests
-  doCheck = false;
+  checkPhase = ''
+    runHook preCheck
+    ${python.interpreter} demo.py
+    runHook postCheck
+  '';
 
   pythonImportsCheck = [ "pygments_better_html" ];
 
   meta = {
+    changelog = "https://github.com/Kwpolska/pygments_better_html/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     homepage = "https://github.com/Kwpolska/pygments_better_html";
     description = "Improved line numbering for Pygments’ HTML formatter";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ hexa ];
   };
-}
+})
