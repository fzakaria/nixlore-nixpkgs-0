From: "Jeremy Fleischman" <jeremyfleischman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] immichframe: refactor to add `updateScript`
Date: Sat, 25 Apr 2026 20:40:01 +0000
Message-ID: <513463.patch.68780c2a6e5c@nixpkgs.nixlore.dev>
In-Reply-To: <513463@nixpkgs.nixlore.dev>
References: <513463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513463/commits/68780c2a6e5c798049eadf358ffe69e9b49bcf6e
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/immichframe/package.nix | 38 ++++++++++---------------
 1 file changed, 15 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/im/immichframe/package.nix b/pkgs/by-name/im/immichframe/package.nix
index dbc88fa3b41e..3605a12a4d70 100644
--- a/pkgs/by-name/im/immichframe/package.nix
+++ b/pkgs/by-name/im/immichframe/package.nix
@@ -3,10 +3,11 @@
   buildNpmPackage,
   dotnet-sdk,
   fetchFromGitHub,
-  fetchpatch,
   lib,
   nixosTests,
   writeShellApplication,
+  _experimental-update-script-combinators,
+  nix-update-script,
 }:
 
 let
@@ -18,32 +19,13 @@ let
     hash = "sha256-YFh+/QWYYtQzBVJUyUuhhKqi9/5waWVX+lw/tov++ws=";
   };
 
-  publishApi = buildDotnetModule {
+  api = buildDotnetModule {
     pname = "immichframe";
     inherit version src;
     projectFile = "ImmichFrame.WebApi/ImmichFrame.WebApi.csproj";
     nugetDeps = ./deps.json;
     dotnet-runtime = dotnet-sdk.aspnetcore;
 
-    patches = [
-      # This not-yet-released commit has landed upstream. It adds a
-      # `IMMICHFRAME_CONFIG_PATH` environment variable for a "configurable"
-      # config path.
-      (fetchpatch {
-        name = "Configurable config path";
-        url = "https://github.com/immichFrame/ImmichFrame/commit/f6680f23bcf107ce27372dfb37809c0f92ebb2f2.patch";
-        hash = "sha256-dQnspQEKixQgBpCvNxrYL51z5wg5BhdN0uTuaXgKQZU=";
-      })
-      # This patch adds an `ApiKeyFile` option, which makes it possible to
-      # configure ImmichFrame without leaking secrets into your configuration.
-      # See [upstream PR](https://github.com/immichFrame/ImmichFrame/pull/511)
-      (fetchpatch {
-        name = "Add a `ApiKeyFile` option";
-        url = "https://github.com/immichFrame/ImmichFrame/commit/f5bb164170460b1020bfe6bce8e8abb3315e32e3.diff";
-        hash = "sha256-F3BVIxcu8Hm6wbWmzVnfgm6XvqdBw4IiS61CDQiMRVg=";
-      })
-    ];
-
     meta.mainProgram = "ImmichFrame.WebApi";
   };
 
@@ -71,10 +53,20 @@ writeShellApplication {
 
   text = ''
     cd ${frontend}
-    exec ${lib.getExe publishApi} "$@"
+    exec ${lib.getExe api} "$@"
   '';
 
-  passthru.tests = { inherit (nixosTests) immichframe; };
+  passthru = {
+    inherit api frontend;
+    updateScript = _experimental-update-script-combinators.sequence [
+      (nix-update-script { attrPath = "immichframe.api"; })
+      (nix-update-script {
+        attrPath = "immichframe.frontend";
+        extraArgs = [ "--version=skip" ];
+      })
+    ];
+    tests = { inherit (nixosTests) immichframe; };
+  };
 
   meta = {
     description = "Display your photos from Immich as a digital photo frame";
