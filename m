From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] mcp-server-time: 2026.8.31 -> 2.1.0
Date: Sat, 24 Oct 2026 21:04:51 +0000
Message-ID: <578499.patch.6b072b38d627@nixpkgs.nixlore.dev>
In-Reply-To: <578499@nixpkgs.nixlore.dev>
References: <578499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578499/commits/6b072b38d627c42fa4bbb458a41ff059f073e41a
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release changelog: https://github.com/modelcontextprotocol/servers/releases/tag/v2.1.0
---
 pkgs/by-name/mc/mcp-server-time/package.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mc/mcp-server-time/package.nix b/pkgs/by-name/mc/mcp-server-time/package.nix
index c555026c63fd..00425aab79e3 100644
--- a/pkgs/by-name/mc/mcp-server-time/package.nix
+++ b/pkgs/by-name/mc/mcp-server-time/package.nix
@@ -6,14 +6,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "mcp-server-time";
-  version = "2026.8.31";
+  version = "2.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "modelcontextprotocol";
     repo = "servers";
-    tag = finalAttrs.version;
-    hash = "sha256-6woyDFfHbv8oZDN7lXrNnjZM8viYsBfMe/NtcHdDZcw=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-gzT45m4S/S7sighNwYw4I01jiLsUrGh+9H9p0neaQDE=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/src/time/";
@@ -32,6 +32,13 @@ python3Packages.buildPythonApplication (finalAttrs: {
   nativeCheckInputs = with python3Packages; [
     freezegun
     pytestCheckHook
+    pytest-asyncio
+  ];
+
+  disabledTests = [
+    # AssertionError: the console script is not installed in this venv
+    "test_console_script_boots_over_stdio"
+    "test_console_script_rejects_an_invalid_local_timezone"
   ];
 
   pythonImportsCheck = [ "mcp_server_time" ];
