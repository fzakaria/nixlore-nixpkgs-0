From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mistral-vibe: 2.2.1 -> 2.3.0
Date: Fri, 27 Feb 2026 18:02:09 +0000
Message-ID: <494888.patch.4485170735e7@nixpkgs.nixlore.dev>
In-Reply-To: <494888@nixpkgs.nixlore.dev>
References: <494888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494888/commits/4485170735e7bb7f46f4272cdad408c525cefcdb
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mistralai/mistral-vibe/compare/v2.2.1...v2.3.0

Changelog: https://github.com/mistralai/mistral-vibe/blob/v2.3.0/CHANGELOG.md
---
 pkgs/by-name/mi/mistral-vibe/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/mistral-vibe/package.nix b/pkgs/by-name/mi/mistral-vibe/package.nix
index dc53f7c71691..dcad705b4937 100644
--- a/pkgs/by-name/mi/mistral-vibe/package.nix
+++ b/pkgs/by-name/mi/mistral-vibe/package.nix
@@ -12,14 +12,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "mistral-vibe";
-  version = "2.2.1";
+  version = "2.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mistralai";
     repo = "mistral-vibe";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vJnykMcnwQDmzq0L4OhPzortliggtK8Hz+iG2cGu8BM=";
+    hash = "sha256-aXRceZAW4XUAXfD8HzGnS6qkFAj6VoTwVepZJmvf48Q=";
   };
 
   build-system = with python3Packages; [
@@ -39,6 +39,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   dependencies = with python3Packages; [
     agent-client-protocol
     anyio
+    cachetools
     cryptography
     gitpython
     giturlparse
@@ -46,6 +47,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     httpx
     keyring
     mcp
+    markdownify
     mistralai
     packaging
     pexpect
@@ -94,6 +96,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
     # All snapshot tests fail with AssertionError
     "tests/snapshots/"
 
+    # Try to invoke `uv run vibe`
+    "tests/e2e/"
+
     # ACP tests require network access
     "tests/acp/test_acp.py"
   ];
