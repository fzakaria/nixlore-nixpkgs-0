From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ha-mcp: 8.6.0 -> 8.7.0
Date: Thu, 22 Oct 2026 13:24:44 +0000
Message-ID: <577370.patch.8e42313e6a68@nixpkgs.nixlore.dev>
In-Reply-To: <577370@nixpkgs.nixlore.dev>
References: <577370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577370/commits/8e42313e6a68fccfd9fa9f16c0ebdcc904dada2c
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/homeassistant-ai/ha-mcp/compare/v8.6.0...v8.7.0

Changelog: https://github.com/homeassistant-ai/ha-mcp/releases/tag/v8.7.0
---
 pkgs/development/python-modules/ha-mcp/default.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/ha-mcp/default.nix b/pkgs/development/python-modules/ha-mcp/default.nix
index 94f2cc80f34d..6cb70b1c3f3c 100644
--- a/pkgs/development/python-modules/ha-mcp/default.nix
+++ b/pkgs/development/python-modules/ha-mcp/default.nix
@@ -2,7 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  setuptools,
+  uv-build,
   cryptography,
   fastmcp,
   httpx,
@@ -19,7 +19,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "ha-mcp";
-  version = "8.6.0";
+  version = "8.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -27,11 +27,16 @@ buildPythonPackage (finalAttrs: {
     repo = "ha-mcp";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-Ime1/iHhFLwMUg3IzWliMGxchwDAFmDt51zJdCnjxfM=";
+    hash = "sha256-UQ6mUpVYWnQCOav8zzjwArmeHfdeh1g5GNFKQHRrO9U=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build>=0.12.17,<0.13" "uv_build"
+  '';
+
   build-system = [
-    setuptools
+    uv-build
   ];
 
   pythonRelaxDeps = true;
