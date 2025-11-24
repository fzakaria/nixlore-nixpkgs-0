From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] coc-diagnostic: 0.24.1 -> 0-unstable-2025-01-15
Date: Mon, 24 Nov 2025 23:34:11 +0000
Message-ID: <464741.patch.c7112f1bd2a4@nixpkgs.nixlore.dev>
In-Reply-To: <464741@nixpkgs.nixlore.dev>
References: <464741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464741/commits/c7112f1bd2a42da65ce5b74b440b2bbcc9626de7
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update to latest commit and add an update script
---
 pkgs/by-name/co/coc-diagnostic/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/co/coc-diagnostic/package.nix b/pkgs/by-name/co/coc-diagnostic/package.nix
index 8a8c8d1bc30a..f1a098900705 100644
--- a/pkgs/by-name/co/coc-diagnostic/package.nix
+++ b/pkgs/by-name/co/coc-diagnostic/package.nix
@@ -7,17 +7,17 @@
   yarnBuildHook,
   nodejs,
   npmHooks,
+  nix-update-script,
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "coc-diagnostic";
-  version = "0.24.1";
+  version = "0-unstable-2025-01-15";
 
   src = fetchFromGitHub {
     owner = "iamcco";
     repo = "coc-diagnostic";
-    # Upstream has no tagged versions
-    rev = "f4b8774bccf1c031da51f8ee52b05bc6b2337bf9";
-    hash = "sha256-+RPNFZ3OmdI9v0mY1VNJPMHs740IXvVJy4WYMgqqQSM=";
+    rev = "1515cae0c7f8e7e4284d046b6aaad7ba665489e4";
+    hash = "sha256-t5hB9lzbyHu0s7m/mYtohF/FW0Ymat9PM9zjdXwKiIM=";
   };
 
   yarnOfflineCache = fetchYarnDeps {
@@ -37,6 +37,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     unlink $out/lib/node_modules/coc-diagnostic/node_modules/.bin/node-which
   '';
 
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
   meta = {
     description = "Diagnostic-languageserver extension for coc.nvim";
     homepage = "https://github.com/iamcco/coc-diagnostic";
