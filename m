From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tclint: 0.8.0 -> 0.9.0
Date: Mon, 03 Aug 2026 12:27:13 +0000
Message-ID: <548803.patch.dce50468d3aa@nixpkgs.nixlore.dev>
In-Reply-To: <548803@nixpkgs.nixlore.dev>
References: <548803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548803/commits/dce50468d3aa4b0f952f9d0f13a961cb343aeead
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tc/tclint/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tc/tclint/package.nix b/pkgs/by-name/tc/tclint/package.nix
index b602814a48fe..e8a00d71aa9a 100644
--- a/pkgs/by-name/tc/tclint/package.nix
+++ b/pkgs/by-name/tc/tclint/package.nix
@@ -16,14 +16,15 @@ let
 in
 pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "tclint";
-  version = "0.8.0";
+  version = "0.9.0";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "nmoroze";
     repo = "tclint";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HEmNdDq8xeGHCLJRvGGa13KaX7iLyyNkv3nYcJsZjrw=";
+    hash = "sha256-+ev/zqZwgW80XmVs8T+Ji37aJMOpr/1QyLAeHJES13Y=";
   };
 
   build-system = with pythonPackages; [
@@ -53,7 +54,6 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     pythonPackages.pytestCheckHook
     versionCheckHook
   ];
-  versionCheckProgramArg = "--version";
 
   disabledTestPaths = [
     # Fails to find lsprotocol in the sandbox, even when added to nativeCheckInputs
