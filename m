From: "Leon Schumacher" <leonsch@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] bloodhound-ce: address reviewer comments
Date: Thu, 13 Nov 2025 22:33:18 +0000
Message-ID: <461387.patch.0dfed49768d2@nixpkgs.nixlore.dev>
In-Reply-To: <461387@nixpkgs.nixlore.dev>
References: <461387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461387/commits/0dfed49768d2112226b222d56c475bc7603c897b
X-GitHub-Login: 42LoCo42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/bloodhound-ce/package.nix | 58 +++++++----------------
 1 file changed, 16 insertions(+), 42 deletions(-)

diff --git a/pkgs/by-name/bl/bloodhound-ce/package.nix b/pkgs/by-name/bl/bloodhound-ce/package.nix
index 0cb1e8a5ef4b..c992da48651a 100644
--- a/pkgs/by-name/bl/bloodhound-ce/package.nix
+++ b/pkgs/by-name/bl/bloodhound-ce/package.nix
@@ -6,16 +6,15 @@
   makeWrapper,
   nodejs_22,
   p7zip,
-  python311,
-  runCommand,
+  python3,
   stdenv,
   yarn-berry_3,
 }:
 let
-  inherit (lib) concatLines flip pipe;
+  inherit (lib) concatLines pipe;
   inherit (lib.versions) major minor patch;
 
-  # reference: https://github.com/SpecterOps/BloodHound/blob/v8.3.1/dockerfiles/bloodhound.Dockerfile
+  # reference: https://github.com/SpecterOps/BloodHound/blob/main/dockerfiles/bloodhound.Dockerfile
 
   pname = "bloodhound-ce";
   version = "8.3.1";
@@ -27,39 +26,15 @@ let
     hash = "sha256-mIoQkxUxv2BktFGSLKo5RVEF/7JByiyCWC2o9GWS9w4=";
   };
 
-  filter = flip pipe [
-    (map (x: ''
-      mkdir -p "$out/${dirOf x}"
-      cp -r "${src}/${x}" "$out/${x}"
-    ''))
-    concatLines
-    (runCommand "filtered-source" { })
-  ];
-
   yarn-berry = yarn-berry_3;
 
-  ##############################################################################
-
   frontend = stdenv.mkDerivation (finalAttrs: {
     pname = "bloodhound-ce-frontend";
-    inherit version;
-
-    src = filter [
-      ".yarn/plugins"
-      ".yarn/releases"
-      ".yarnrc.yml"
-      "cmd/ui"
-      "constraints.pro"
-      "package.json"
-      "packages/javascript"
-      "yarn-workspaces.json"
-      "yarn.lock"
-    ];
+    inherit version src;
 
     patches = [
       # cmd/ui/package.json includes "git@github.com:BloodHoundAD/dagre.git"
-      # which is fetched using SSH, and that doesn't work in the Nix sandbox
-      # so we just replace it with a standard HTTPS URL
+      # which requires a valid SSH credential to fetch
       ./fetch-dagrejs-via-https.patch
     ];
 
@@ -67,7 +42,13 @@ let
       nodejs_22
       yarn-berry
       yarn-berry.yarnBerryConfigHook
-      python311 # for node-gyp builds
+
+      # for node-gyp builds
+      (python3.withPackages (
+        p: with p; [
+          distutils
+        ]
+      ))
     ];
 
     missingHashes = ./missing-hashes.json;
@@ -77,7 +58,9 @@ let
       hash = "sha256-0OXOZ9QVpOxqE4r1Gj0dOlEijY+JAqOvanntp5D5t1M=";
     };
 
-    env.JOBS = "max";
+    preConfigure = ''
+      export JOBS=$NIX_BUILD_CORES
+    '';
 
     buildPhase = ''
       runHook preBuild
@@ -92,8 +75,6 @@ let
     '';
   });
 
-  ##############################################################################
-
   collectors =
     let
       azver = "v2.8.1";
@@ -171,14 +152,7 @@ let
       ];
 in
 buildGoModule {
-  inherit pname version;
-
-  src = filter [
-    "cmd/api"
-    "go.mod"
-    "go.sum"
-    "packages/go"
-  ];
+  inherit pname version src;
 
   nativeBuildInputs = [
     makeWrapper
