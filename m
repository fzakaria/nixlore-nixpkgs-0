From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ha-mcp: restrict update script to release versions
Date: Sun, 15 Feb 2026 02:52:35 +0000
Message-ID: <490553.patch.cceec040d090@nixpkgs.nixlore.dev>
In-Reply-To: <490553@nixpkgs.nixlore.dev>
References: <490553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490553/commits/cceec040d090c8c8fc1c8765ae8a6810a2c84e2e
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream repo tags both releases (v6.6.1) and dev builds
(v6.6.1.dev211). Without a version regex, the update bot picks up dev
tags and opens spurious PRs (e.g. #490377).

Add a --version-regex that matches only three-segment release versions.
---
 pkgs/by-name/ha/ha-mcp/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ha/ha-mcp/package.nix b/pkgs/by-name/ha/ha-mcp/package.nix
index c7a62aee4860..a1bd0d192ba1 100644
--- a/pkgs/by-name/ha/ha-mcp/package.nix
+++ b/pkgs/by-name/ha/ha-mcp/package.nix
@@ -2,6 +2,7 @@
   lib,
   python3Packages,
   fetchFromGitHub,
+  nix-update-script,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
@@ -37,6 +38,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
   # Tests require a running Home Assistant instance
   doCheck = false;
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version-regex=^v([0-9]+\\.[0-9]+\\.[0-9]+)$" ];
+  };
+
   pythonImportsCheck = [ "ha_mcp" ];
 
   meta = {
