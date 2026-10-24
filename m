From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] amd-debug-tools: enable cysystemd support
Date: Sat, 24 Oct 2026 18:24:43 +0000
Message-ID: <578420.patch.9c849720d6ab@nixpkgs.nixlore.dev>
In-Reply-To: <578420@nixpkgs.nixlore.dev>
References: <578420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578420/commits/9c849720d6ab7259b5f5742e5f1d6a3d09eb89c1
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Required for reading the journal for kernel logs
---
 pkgs/by-name/am/amd-debug-tools/package.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/by-name/am/amd-debug-tools/package.nix b/pkgs/by-name/am/amd-debug-tools/package.nix
index 226caa0d22ba..97817cc4ed0a 100644
--- a/pkgs/by-name/am/amd-debug-tools/package.nix
+++ b/pkgs/by-name/am/amd-debug-tools/package.nix
@@ -32,11 +32,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     pyudev
     seaborn
     tabulate
-  ];
-
-  # Not available in nixpkgs as of 2025-11-15.
-  pythonRemoveDeps = [
-    "cysystemd"
+    cysystemd
   ];
 
   makeWrapperArgs = [
