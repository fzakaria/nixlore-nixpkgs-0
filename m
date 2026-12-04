From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slimevr-server: unbreak on darwin
Date: Fri, 04 Dec 2026 06:36:04 +0000
Message-ID: <597361.patch.49e8d143dc64@nixpkgs.nixlore.dev>
In-Reply-To: <597361@nixpkgs.nixlore.dev>
References: <597361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597361/commits/49e8d143dc64ff489f24087c3c3752743eee5760
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Crush:copilot/gemini-4-neon
---
 pkgs/by-name/sl/slimevr-server/package.nix | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sl/slimevr-server/package.nix b/pkgs/by-name/sl/slimevr-server/package.nix
index 97f009fbca92..e4cabd1ef384 100644
--- a/pkgs/by-name/sl/slimevr-server/package.nix
+++ b/pkgs/by-name/sl/slimevr-server/package.nix
@@ -24,10 +24,12 @@ let
       '';
     in
     "-Djna.library.path='${
-      lib.makeLibraryPath [
-        hidapi
-        libhidapi
-      ]
+      lib.makeLibraryPath (
+        [
+          hidapi
+        ]
+        ++ lib.optional stdenv.hostPlatform.isLinux libhidapi
+      )
     }'";
 in
 
@@ -65,6 +67,11 @@ stdenv.mkDerivation (finalAttrs: {
   # this is required for using mitm-cache on Darwin
   __darwinAllowLocalNetworking = true;
 
+  # Fix Gradle daemon connection inside the Darwin sandbox
+  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+    JAVA_TOOL_OPTIONS = "-Djava.net.preferIPv4Stack=true";
+  };
+
   gradleFlags = [ "-Dorg.gradle.java.home=${java}" ];
 
   gradleBuildTask = "shadowJar";
@@ -99,7 +106,6 @@ stdenv.mkDerivation (finalAttrs: {
       loucass003
     ];
     platforms = with lib.platforms; darwin ++ linux;
-    broken = stdenv.hostPlatform.isDarwin;
     mainProgram = "slimevr-server";
   };
 })
