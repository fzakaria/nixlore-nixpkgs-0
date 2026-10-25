From: "Amadej Kastelic" <amadejkastelic7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mcp-nixos: use mcp_1
Date: Sun, 25 Oct 2026 13:56:07 +0000
Message-ID: <578808.patch.3201cb18ddc0@nixpkgs.nixlore.dev>
In-Reply-To: <578808@nixpkgs.nixlore.dev>
References: <578808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578808/commits/3201cb18ddc06d87e402775e385251e3102c5b74
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mcp-nixos/package.nix | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/mc/mcp-nixos/package.nix b/pkgs/by-name/mc/mcp-nixos/package.nix
index 04ea0859b51c..b7da6439b1e0 100644
--- a/pkgs/by-name/mc/mcp-nixos/package.nix
+++ b/pkgs/by-name/mc/mcp-nixos/package.nix
@@ -3,7 +3,14 @@
   fetchFromGitHub,
   python3Packages,
 }:
-
+let
+  pythonPackages = python3Packages.overrideScope (
+    final: prev: {
+      # mcp v2 breaks fastmcp-slim
+      mcp = final.mcp_1;
+    }
+  );
+in
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "mcp-nixos";
   version = "3.0.1";
@@ -16,15 +23,15 @@ python3Packages.buildPythonApplication (finalAttrs: {
     hash = "sha256-S6elg+nneCdUwpG6Y9ABMr/bbRfzCvls0ba2Vva22Lk=";
   };
 
-  build-system = [ python3Packages.hatchling ];
+  build-system = [ pythonPackages.hatchling ];
 
-  dependencies = with python3Packages; [
+  dependencies = with pythonPackages; [
     beautifulsoup4
     fastmcp
     requests
   ];
 
-  nativeCheckInputs = with python3Packages; [
+  nativeCheckInputs = with pythonPackages; [
     pytestCheckHook
     pytest-asyncio
     pytest-cov-stub
