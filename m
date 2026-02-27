From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flutter: use dart-source in linux
Date: Fri, 27 Feb 2026 10:49:11 +0000
Message-ID: <494687.patch.f667281ab6b1@nixpkgs.nixlore.dev>
In-Reply-To: <494687@nixpkgs.nixlore.dev>
References: <494687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494687/commits/f667281ab6b194e50b6c5532295bb689e7713202
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/compilers/flutter/default.nix | 13 +++++++---
 .../flutter/update/get-dart-hashes.nix.in     | 25 +++++++++++++------
 .../compilers/flutter/update/update.py        |  2 +-
 .../compilers/flutter/versions/3_41/data.json |  3 +--
 4 files changed, 28 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/compilers/flutter/default.nix b/pkgs/development/compilers/flutter/default.nix
index 2c886bf529fc..6e37d59e2ea4 100644
--- a/pkgs/development/compilers/flutter/default.nix
+++ b/pkgs/development/compilers/flutter/default.nix
@@ -53,15 +53,20 @@ let
         dart =
           let
             hash =
-              dartHash.${stdenv.hostPlatform.system}
-                or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+              dartHash.${
+                if (stdenv.hostPlatform.isLinux && (lib.versionAtLeast version "3.41")) then
+                  "linux"
+                else
+                  stdenv.hostPlatform.system
+              } or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
           in
           (
             if lib.versionAtLeast version "3.41" then
-              (dart-bin.overrideAttrs (oldAttrs: {
+              (dart.overrideAttrs (oldAttrs: {
                 version = dartVersion;
                 src = oldAttrs.src.overrideAttrs (_: {
-                  inherit hash;
+                  version = dartVersion;
+                  outputHash = hash;
                 });
               }))
             else
diff --git a/pkgs/development/compilers/flutter/update/get-dart-hashes.nix.in b/pkgs/development/compilers/flutter/update/get-dart-hashes.nix.in
index 0972a3578b52..39c0354c71f7 100644
--- a/pkgs/development/compilers/flutter/update/get-dart-hashes.nix.in
+++ b/pkgs/development/compilers/flutter/update/get-dart-hashes.nix.in
@@ -1,5 +1,6 @@
 {
   lib,
+  dart,
   fetchurl,
 }:
 
@@ -7,16 +8,24 @@ let
   dartVersion = "@dart_version@";
   system =
     {
-      x86_64-linux = "linux-x64";
-      aarch64-linux = "linux-arm64";
+      linux = "linux";
       x86_64-darwin = "macos-x64";
       aarch64-darwin = "macos-arm64";
     }
     ."@platform@";
 in
-fetchurl {
-  url = "https://storage.googleapis.com/dart-archive/channels/${
-    if lib.strings.hasSuffix ".beta" dartVersion then "beta" else "stable"
-  }/release/${dartVersion}/sdk/dartsdk-${system}-release.zip";
-  hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
-}
+if (system == "linux") then
+  (dart.overrideAttrs (oldAttrs: {
+    version = dartVersion;
+    src = oldAttrs.src.overrideAttrs (_: {
+      version = dartVersion;
+      outputHash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
+    });
+  }))
+else
+  fetchurl {
+    url = "https://storage.googleapis.com/dart-archive/channels/${
+      if lib.strings.hasSuffix ".beta" dartVersion then "beta" else "stable"
+    }/release/${dartVersion}/sdk/dartsdk-${system}-release.zip";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
+  }
diff --git a/pkgs/development/compilers/flutter/update/update.py b/pkgs/development/compilers/flutter/update/update.py
index 7a28cc46d949..af1043d89e1e 100755
--- a/pkgs/development/compilers/flutter/update/update.py
+++ b/pkgs/development/compilers/flutter/update/update.py
@@ -153,7 +153,7 @@ def get_artifact_hashes(flutter_compact_version):
 
 
 def get_dart_hashes(dart_version, channel):
-    platforms = ["x86_64-linux", "aarch64-linux", "x86_64-darwin", "aarch64-darwin"]
+    platforms = ["linux", "x86_64-darwin", "aarch64-darwin"]
     result_dict = {}
     for platform in platforms:
         code = load_code(
diff --git a/pkgs/development/compilers/flutter/versions/3_41/data.json b/pkgs/development/compilers/flutter/versions/3_41/data.json
index 28a3fb27b223..97c144cb5c5e 100644
--- a/pkgs/development/compilers/flutter/versions/3_41/data.json
+++ b/pkgs/development/compilers/flutter/versions/3_41/data.json
@@ -16,8 +16,7 @@
   },
   "dartVersion": "3.11.0",
   "dartHash": {
-    "x86_64-linux": "sha256-8xcptWe+MYx8wjva/muamX+n3b+CnfUBbwZiJ7aqDJk=",
-    "aarch64-linux": "sha256-dr/vXICcCCF332xRu/SADY1NdV8ulvt1Fiv40rAy74M=",
+    "linux": "sha256-7y6kNpjWpc8+4Rhv+GuMnV5xHCQ5om2/3woZOJ8wYSc=",
     "x86_64-darwin": "sha256-Wlwpx6g4EmkzKAEyaxHMrc8M/nMB7QGj8G6BdmvLjXQ=",
     "aarch64-darwin": "sha256-IjJFpC6rG4EeUC4VYluGcHX/4BLenrU3Skzd4u4IdTQ="
   },
