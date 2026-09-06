From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mcp-server-{filesystem,memory,sequential-thinking}: migrate to typescript 7
Date: Sun, 06 Sep 2026 12:32:17 +0000
Message-ID: <560526.patch.42af1bcd3c17@nixpkgs.nixlore.dev>
In-Reply-To: <560526@nixpkgs.nixlore.dev>
References: <560526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560526/commits/42af1bcd3c175c2a2022793d0d02a62a754fb4ea
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mcp-server-filesystem/package.nix      | 10 ++++++++--
 pkgs/by-name/mc/mcp-server-memory/package.nix          | 10 ++++++++--
 .../mc/mcp-server-sequential-thinking/package.nix      | 10 ++++++++--
 3 files changed, 24 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/mc/mcp-server-filesystem/package.nix b/pkgs/by-name/mc/mcp-server-filesystem/package.nix
index a5b6b3856703..7bebe6053fc5 100644
--- a/pkgs/by-name/mc/mcp-server-filesystem/package.nix
+++ b/pkgs/by-name/mc/mcp-server-filesystem/package.nix
@@ -1,7 +1,8 @@
 {
   lib,
   buildNpmPackage,
-  typescript_5,
+  yq-go,
+  typescript_7,
   fetchFromGitHub,
 }:
 
@@ -16,8 +17,13 @@ buildNpmPackage (finalAttrs: {
     hash = "sha256-tRx/ZCyHnDP3BmK/xOgVKtjlKCyKUfIll8y1sSDgzV8=";
   };
 
+  postPatch = ''
+    yq -i '.compilerOptions.types = ["node"]' tsconfig.json
+  '';
+
   nativeBuildInputs = [
-    typescript_5
+    yq-go
+    typescript_7
   ];
 
   dontNpmPrune = true;
diff --git a/pkgs/by-name/mc/mcp-server-memory/package.nix b/pkgs/by-name/mc/mcp-server-memory/package.nix
index 2ee48307363c..fde6591d9532 100644
--- a/pkgs/by-name/mc/mcp-server-memory/package.nix
+++ b/pkgs/by-name/mc/mcp-server-memory/package.nix
@@ -1,7 +1,8 @@
 {
   lib,
   buildNpmPackage,
-  typescript_5,
+  yq-go,
+  typescript_7,
   fetchFromGitHub,
 }:
 
@@ -16,8 +17,13 @@ buildNpmPackage (finalAttrs: {
     hash = "sha256-tRx/ZCyHnDP3BmK/xOgVKtjlKCyKUfIll8y1sSDgzV8=";
   };
 
+  postPatch = ''
+    yq -i '.compilerOptions.types = ["node"]' tsconfig.json
+  '';
+
   nativeBuildInputs = [
-    typescript_5
+    yq-go
+    typescript_7
   ];
 
   dontNpmPrune = true;
diff --git a/pkgs/by-name/mc/mcp-server-sequential-thinking/package.nix b/pkgs/by-name/mc/mcp-server-sequential-thinking/package.nix
index 66f70b4a02c8..46237b9d11da 100644
--- a/pkgs/by-name/mc/mcp-server-sequential-thinking/package.nix
+++ b/pkgs/by-name/mc/mcp-server-sequential-thinking/package.nix
@@ -1,7 +1,8 @@
 {
   lib,
   buildNpmPackage,
-  typescript_5,
+  yq-go,
+  typescript_7,
   fetchFromGitHub,
 }:
 
@@ -16,8 +17,13 @@ buildNpmPackage (finalAttrs: {
     hash = "sha256-tRx/ZCyHnDP3BmK/xOgVKtjlKCyKUfIll8y1sSDgzV8=";
   };
 
+  postPatch = ''
+    yq -i '.compilerOptions.types = ["node"]' tsconfig.json
+  '';
+
   nativeBuildInputs = [
-    typescript_5
+    yq-go
+    typescript_7
   ];
 
   dontNpmPrune = true;
