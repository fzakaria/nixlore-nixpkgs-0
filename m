From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] retool: modernize
Date: Tue, 13 Jan 2026 13:29:38 +0000
Message-ID: <479685.patch.08465e9f6381@nixpkgs.nixlore.dev>
In-Reply-To: <479685@nixpkgs.nixlore.dev>
References: <479685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479685/commits/08465e9f6381a7ef3ed3befd24e80f244e37afab
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/retool/package.nix | 21 +++++++++------------
 1 file changed, 9 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/re/retool/package.nix b/pkgs/by-name/re/retool/package.nix
index de942afff097..664862da8380 100644
--- a/pkgs/by-name/re/retool/package.nix
+++ b/pkgs/by-name/re/retool/package.nix
@@ -6,27 +6,24 @@
   qt6,
 }:
 
-python3.pkgs.buildPythonApplication rec {
+python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "retool";
   version = "2.4.5";
-
   pyproject = true;
-  disabled = python3.pkgs.pythonOlder "3.10";
 
   src = fetchFromGitHub {
     owner = "unexpectedpanda";
     repo = "retool";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-q1v/VPcKIMGcAtnELKUpVgRGPyMmL8zJr5RdOClCwoc=";
   };
 
-  nativeBuildInputs = with python3.pkgs; [
-    hatchling
-    qt6.wrapQtAppsHook
-  ];
-
   pythonRelaxDeps = true;
 
+  build-system = with python3.pkgs; [ hatchling ];
+
+  nativeBuildInputs = [ qt6.wrapQtAppsHook ];
+
   buildInputs = [
     qt6.qtbase
   ]
@@ -34,7 +31,7 @@ python3.pkgs.buildPythonApplication rec {
     qt6.qtwayland
   ];
 
-  propagatedBuildInputs = with python3.pkgs; [
+  dependencies = with python3.pkgs; [
     alive-progress
     darkdetect
     lxml
@@ -50,8 +47,8 @@ python3.pkgs.buildPythonApplication rec {
   meta = {
     description = "Better filter tool for Redump and No-Intro dats";
     homepage = "https://github.com/unexpectedpanda/retool";
-    changelog = "https://github.com/unexpectedpanda/retool/blob/${src.tag}/changelog.md";
+    changelog = "https://github.com/unexpectedpanda/retool/blob/${finalAttrs.src.tag}/changelog.md";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ thiagokokada ];
   };
-}
+})
