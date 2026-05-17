From: "Lein Matsumaru" <applePrincess@applePrincess.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python3Packages.pytest-md-report: relax typepy
Date: Sun, 17 May 2026 06:11:06 +0000
Message-ID: <521166.patch.b0b7795b646b@nixpkgs.nixlore.dev>
In-Reply-To: <521166@nixpkgs.nixlore.dev>
References: <521166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521166/commits/b0b7795b646be33e242af71ff74802c91d542294
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytest-md-report/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/pytest-md-report/default.nix b/pkgs/development/python-modules/pytest-md-report/default.nix
index 676b41729691..867ac7364909 100644
--- a/pkgs/development/python-modules/pytest-md-report/default.nix
+++ b/pkgs/development/python-modules/pytest-md-report/default.nix
@@ -9,6 +9,7 @@
   tcolorpy,
   typepy,
   pytestCheckHook,
+  pythonRelaxDepsHook,
 }:
 
 buildPythonPackage rec {
@@ -39,6 +40,10 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "pytest_md_report" ];
 
+  pythonRelaxDeps = [
+    "typepy"
+  ];
+
   meta = {
     description = "Pytest plugin to make a test results report with Markdown table format";
     homepage = "https://github.com/thombashi/pytest-md-report";
