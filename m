From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] prettier: make plugin bundling actually work
Date: Thu, 23 Oct 2025 00:37:56 +0000
Message-ID: <454726.patch.2597cbe7afeb@nixpkgs.nixlore.dev>
In-Reply-To: <454726@nixpkgs.nixlore.dev>
References: <454726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454726/commits/2597cbe7afeb1ea89c64028009512dbb66e02b51
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prettier/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pr/prettier/package.nix b/pkgs/by-name/pr/prettier/package.nix
index 8dfbef2faab4..c9886eb4fff8 100644
--- a/pkgs/by-name/pr/prettier/package.nix
+++ b/pkgs/by-name/pr/prettier/package.nix
@@ -98,12 +98,12 @@ let
     # Arguments
 
     plugin
-    : Attribute set with `.packageName` and `.outPath` defined
+    : Attribute set with `.pname` and `.outPath` defined
   */
   nodeEntryPointOf =
     plugin:
     let
-      pluginDir = "${plugin.outPath}/lib/node_modules/${plugin.packageName}";
+      pluginDir = "${plugin.outPath}/lib/node_modules/${plugin.pname}";
 
       packageJsonAttrs = builtins.fromJSON (builtins.readFile "${pluginDir}/package.json");
 
@@ -118,10 +118,10 @@ let
       pathAbsoluteFallback
     else
       lib.warn ''
-        ${plugin.packageName}: error context, tried finding entry point under;
+        ${plugin.pname}: error context, tried finding entry point under;
         pathAbsoluteNaive -> ${pathAbsoluteNaive}
         pathAbsoluteFallback -> ${pathAbsoluteFallback}
-      '' throw ''${plugin.packageName}: does not provide parse-able entry point'';
+      '' throw ''${plugin.pname}: does not provide parse-able entry point'';
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "prettier";
