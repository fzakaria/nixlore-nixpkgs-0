From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] mcp-nixos: drop mcp_1 override
Date: Tue, 15 Sep 2026 07:14:59 +0000
Message-ID: <563493.patch.9d413e689c8a@nixpkgs.nixlore.dev>
In-Reply-To: <563493@nixpkgs.nixlore.dev>
References: <563493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563493/commits/9d413e689c8a8c1a85bc2f92340282e1a89ab27f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was a workaround for fastmcp 3 being broken with mcp 2. mcp-nixos only
uses fastmcp, and supports fastmcp 4.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/mc/mcp-nixos/package.nix | 14 +++-----------
 1 file changed, 3 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/mc/mcp-nixos/package.nix b/pkgs/by-name/mc/mcp-nixos/package.nix
index f2599815a844..3d334606a3bd 100644
--- a/pkgs/by-name/mc/mcp-nixos/package.nix
+++ b/pkgs/by-name/mc/mcp-nixos/package.nix
@@ -3,14 +3,6 @@
   fetchFromGitHub,
   python3Packages,
 }:
-let
-  pythonPackages = python3Packages.overrideScope (
-    final: prev: {
-      # mcp v2 breaks fastmcp-slim
-      mcp = final.mcp_1;
-    }
-  );
-in
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "mcp-nixos";
   version = "3.0.2";
@@ -23,15 +15,15 @@ python3Packages.buildPythonApplication (finalAttrs: {
     hash = "sha256-dugBcQqUWItvuO3VYFANm/istcVwGilwzZ33cfaSW3g=";
   };
 
-  build-system = [ pythonPackages.hatchling ];
+  build-system = [ python3Packages.hatchling ];
 
-  dependencies = with pythonPackages; [
+  dependencies = with python3Packages; [
     beautifulsoup4
     fastmcp
     requests
   ];
 
-  nativeCheckInputs = with pythonPackages; [
+  nativeCheckInputs = with python3Packages; [
     pytestCheckHook
     pytest-asyncio
     pytest-cov-stub
