From: =?utf-8?q?Gabriel_N=C3=BCtzi?= <gnuetzi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codecov-cli: fix bug due to wrong relaxed dependency
Date: Thu, 02 Jul 2026 14:33:07 +0000
Message-ID: <537826.patch.1b4756921fe7@nixpkgs.nixlore.dev>
In-Reply-To: <537826@nixpkgs.nixlore.dev>
References: <537826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537826/commits/1b4756921fe7c109f8a1c779063ac70d06386ac6
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codecov-cli/package.nix | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/codecov-cli/package.nix b/pkgs/by-name/co/codecov-cli/package.nix
index 676417a9ec6b..f5043d0dc516 100644
--- a/pkgs/by-name/co/codecov-cli/package.nix
+++ b/pkgs/by-name/co/codecov-cli/package.nix
@@ -2,7 +2,20 @@
   lib,
   python3Packages,
   fetchFromGitHub,
+  fetchPypi,
 }:
+let
+  # Due to bug:
+  # https://github.com/codecov/codecov-cli/issues/721
+  click_8_2 = python3Packages.click.overridePythonAttrs (old: rec {
+    version = "8.2.1";
+    src = fetchPypi {
+      pname = "click";
+      inherit version;
+      hash = "sha256-J8SRzAXZaNJx1aHbE+O1oYRjbZ2TDxSMULA48NBkYgI=";
+    };
+  });
+in
 
 python3Packages.buildPythonApplication rec {
   pname = "codecov-cli";
@@ -21,12 +34,11 @@ python3Packages.buildPythonApplication rec {
   build-system = with python3Packages; [ setuptools ];
 
   pythonRelaxDeps = [
-    "click"
     "responses"
   ];
 
   dependencies = with python3Packages; [
-    click
+    click_8_2
     ijson
     pyyaml
     responses
