From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: split makeWrapperArgs properly in node apps
Date: Mon, 26 Oct 2026 19:57:25 +0000
Message-ID: <579368.patch.7ddcb4e71e55@nixpkgs.nixlore.dev>
In-Reply-To: <579368@nixpkgs.nixlore.dev>
References: <579368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579368/commits/7ddcb4e71e558c56b42dc3271465303bea405c5d
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librechat/package.nix      | 4 +++-
 pkgs/by-name/no/node-gyp/package.nix       | 6 +++++-
 pkgs/by-name/ta/task-master-ai/package.nix | 7 ++++++-
 3 files changed, 14 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/librechat/package.nix b/pkgs/by-name/li/librechat/package.nix
index 57fec319c37b..b6a09851ba06 100644
--- a/pkgs/by-name/li/librechat/package.nix
+++ b/pkgs/by-name/li/librechat/package.nix
@@ -52,7 +52,9 @@ buildNpmPackage (finalAttrs: {
     # Upstream defaults to the immutable package directory.
     # As a functioning default, we set this to the current working directory (through a relative logs path),
     # but make it easy for the module to override.
-    "--set-default LIBRECHAT_LOG_DIR ./logs"
+    "--set-default"
+    "LIBRECHAT_LOG_DIR"
+    "./logs"
   ];
 
   # npmConfigHook only patches the root node_modules
diff --git a/pkgs/by-name/no/node-gyp/package.nix b/pkgs/by-name/no/node-gyp/package.nix
index 1e1242359e62..5bcf579ae841 100644
--- a/pkgs/by-name/no/node-gyp/package.nix
+++ b/pkgs/by-name/no/node-gyp/package.nix
@@ -31,7 +31,11 @@ buildNpmPackage rec {
 
   # Teach node-gyp to use nodejs headers locally rather that download them form https://nodejs.org.
   # This is important when build nodejs packages in sandbox.
-  makeWrapperArgs = [ "--set npm_config_nodedir ${nodejs}" ];
+  makeWrapperArgs = [
+    "--set"
+    "npm_config_nodedir"
+    nodejs
+  ];
 
   passthru.updateScript = ./update.sh;
 
diff --git a/pkgs/by-name/ta/task-master-ai/package.nix b/pkgs/by-name/ta/task-master-ai/package.nix
index 4f9f46fa8bc9..27ab7785d212 100644
--- a/pkgs/by-name/ta/task-master-ai/package.nix
+++ b/pkgs/by-name/ta/task-master-ai/package.nix
@@ -24,7 +24,12 @@ buildNpmPackage (finalAttrs: {
 
   npmFlags = [ "--ignore-scripts" ];
 
-  makeWrapperArgs = [ "--prefix PATH : ${lib.makeBinPath [ nodejs ]}" ];
+  makeWrapperArgs = [
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [ nodejs ])
+  ];
 
   passthru.updateScript = nix-update-script { };
 
