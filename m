From: "Vincent Haupert" <vincent.haupert@yaxi.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codecov-cli: 10.4.0 -> 11.2.6
Date: Sun, 01 Feb 2026 15:51:02 +0000
Message-ID: <485958.patch.45f41ec40a51@nixpkgs.nixlore.dev>
In-Reply-To: <485958@nixpkgs.nixlore.dev>
References: <485958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485958/commits/45f41ec40a517d588f53beca7cf172d5c814da28
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Codecov moved the `codecov-cli` code to the getsentry/prevent-cli
project.
---
 pkgs/by-name/co/codecov-cli/package.nix | 35 ++++++++-----------------
 1 file changed, 11 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/co/codecov-cli/package.nix b/pkgs/by-name/co/codecov-cli/package.nix
index fe59d237e9d5..676417a9ec6b 100644
--- a/pkgs/by-name/co/codecov-cli/package.nix
+++ b/pkgs/by-name/co/codecov-cli/package.nix
@@ -6,45 +6,32 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "codecov-cli";
-  version = "10.4.0";
+  version = "11.2.6";
   pyproject = true;
 
-  src =
-    (fetchFromGitHub {
-      owner = "codecov";
-      repo = "codecov-cli";
-      tag = "v${version}";
-      hash = "sha256-R1GFQ81N/e2OX01oSs8Xs+PM0JKVZofiUPADVdxCzWk=";
-      fetchSubmodules = true;
-    }).overrideAttrs
-      (_: {
-        env = {
-          GIT_CONFIG_COUNT = 1;
-          GIT_CONFIG_KEY_0 = "url.https://github.com/.insteadOf";
-          GIT_CONFIG_VALUE_0 = "git@github.com:";
-        };
-      });
+  src = fetchFromGitHub {
+    owner = "getsentry";
+    repo = "prevent-cli";
+    tag = "v${version}";
+    hash = "sha256-8KBemqwMqiio4pnftsBgnFj69Bgb5jQr5YlMegujPZY=";
+  };
+
+  sourceRoot = "${src.name}/${pname}";
 
   build-system = with python3Packages; [ setuptools ];
 
   pythonRelaxDeps = [
-    "httpx"
+    "click"
     "responses"
-    "test-results-parser"
-    "tree-sitter"
   ];
 
   dependencies = with python3Packages; [
     click
-    httpx
     ijson
     pyyaml
-    regex
     responses
-    test-results-parser
-    tree-sitter
     sentry-sdk
-    wrapt
+    test-results-parser
   ];
 
   meta = {
