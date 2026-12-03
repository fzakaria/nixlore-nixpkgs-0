From: "cktiel" <tiel@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] obj2tiles: 1.0.13 -> 1.12.0
Date: Thu, 03 Dec 2026 07:35:14 +0000
Message-ID: <596939.patch.60acd6652d46@nixpkgs.nixlore.dev>
In-Reply-To: <596939@nixpkgs.nixlore.dev>
References: <596939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596939/commits/60acd6652d460dca46805d3c28f92ebbd24d05e4
X-GitHub-Login: cktiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ob/obj2tiles/deps.json   | 13 +++++++++----
 pkgs/by-name/ob/obj2tiles/package.nix | 12 +++++++++---
 2 files changed, 18 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ob/obj2tiles/deps.json b/pkgs/by-name/ob/obj2tiles/deps.json
index 61c3ac153ece..867538223724 100644
--- a/pkgs/by-name/ob/obj2tiles/deps.json
+++ b/pkgs/by-name/ob/obj2tiles/deps.json
@@ -1,4 +1,9 @@
 [
+  {
+    "pname": "BitMiracle.LibTiff.NET",
+    "version": "2.4.660",
+    "hash": "sha256-J3nFOSYvXGizfrGdYiIOF/zKvMQJ/KaUi+lSmmD/9Xo="
+  },
   {
     "pname": "CommandLineParser",
     "version": "2.9.1",
@@ -6,12 +11,12 @@
   },
   {
     "pname": "Newtonsoft.Json",
-    "version": "13.0.3",
-    "hash": "sha256-hy/BieY4qxBWVVsDqqOPaLy1QobiIapkbrESm6v2PHc="
+    "version": "13.0.4",
+    "hash": "sha256-8JCB1FdAW681qXP6DFDWvycu1oPyVoxaYgpJ2pUvZSk="
   },
   {
     "pname": "SixLabors.ImageSharp",
-    "version": "3.1.5",
-    "hash": "sha256-3UehX9T+I81nfgv2dTHlpoPgYzXFk7kHr1mmlQOCBfw="
+    "version": "3.1.12",
+    "hash": "sha256-FR8v74w4P/1AZdW5ARW0y8zgDqLtvhxQmL1CKv68xR0="
   }
 ]
diff --git a/pkgs/by-name/ob/obj2tiles/package.nix b/pkgs/by-name/ob/obj2tiles/package.nix
index 7ee5817026c2..bc01c1df81ce 100644
--- a/pkgs/by-name/ob/obj2tiles/package.nix
+++ b/pkgs/by-name/ob/obj2tiles/package.nix
@@ -2,19 +2,22 @@
   lib,
   buildDotnetModule,
   fetchFromGitHub,
+  dotnetCorePackages,
   versionCheckHook,
   nix-update-script,
 }:
 
 buildDotnetModule (finalAttrs: {
   pname = "obj2tiles";
-  version = "1.0.13";
+  version = "1.12.0";
   src = fetchFromGitHub {
     owner = "OpenDroneMap";
     repo = "Obj2Tiles";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GLMLBmkVhuh8iYAxjD2XXnOvkw8dMuKTH49vvvSNHBI=";
+    hash = "sha256-BOBCKaQohM9ChXVBcJoxiVMBBqUsZ6okZOI7QlAECWA=";
   };
+  dotnet-sdk = dotnetCorePackages.sdk_10_0;
+  dotnet-runtime = dotnetCorePackages.runtime_10_0;
   projectFile = "Obj2Tiles/Obj2Tiles.csproj";
   nugetDeps = ./deps.json;
   nativeInstallCheckInputs = [ versionCheckHook ];
@@ -25,7 +28,10 @@ buildDotnetModule (finalAttrs: {
     homepage = "https://github.com/OpenDroneMap/Obj2Tiles";
     changelog = "https://github.com/OpenDroneMap/Obj2Tiles/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.agpl3Only;
-    maintainers = with lib.maintainers; [ mapperfr ];
+    maintainers = with lib.maintainers; [
+      mapperfr
+      cktiel
+    ];
     mainProgram = "Obj2Tiles";
   };
 })
