From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] oterm: drop mcp_1 override
Date: Tue, 15 Sep 2026 07:15:01 +0000
Message-ID: <563493.patch.1bc434b7945c@nixpkgs.nixlore.dev>
In-Reply-To: <563493@nixpkgs.nixlore.dev>
References: <563493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563493/commits/1bc434b7945cdc9aba1bb770a99ea78ad34fa65a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fastmcp 4 works with the default mcp v2. Under the `mcp_1` scope, mcp-types
picked up the mcp 1.x source and failed to build.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ot/oterm/package.nix | 14 +++-----------
 1 file changed, 3 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ot/oterm/package.nix b/pkgs/by-name/ot/oterm/package.nix
index 45597d63deb4..9df2525278b9 100644
--- a/pkgs/by-name/ot/oterm/package.nix
+++ b/pkgs/by-name/ot/oterm/package.nix
@@ -8,15 +8,7 @@
   nix-update-script,
 }:
 
-let
-  pythonPackages = python3Packages.overrideScope (
-    final: prev: {
-      # mcp v2 breaks fastmcp-slim
-      mcp = final.mcp_1;
-    }
-  );
-in
-pythonPackages.buildPythonApplication (finalAttrs: {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "oterm";
   version = "0.26.0";
   pyproject = true;
@@ -32,10 +24,10 @@ pythonPackages.buildPythonApplication (finalAttrs: {
 
   pythonRelaxDeps = true;
 
-  build-system = with pythonPackages; [ hatchling ];
+  build-system = with python3Packages; [ hatchling ];
 
   dependencies =
-    with pythonPackages;
+    with python3Packages;
     [
       aiosql
       aiosqlite
