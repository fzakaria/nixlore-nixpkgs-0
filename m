From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/39] flutterPlatformArtifacts: enable strictDeps, enable structuredAttrs
Date: Sun, 13 Sep 2026 16:10:27 +0000
Message-ID: <562933.patch.d3a6768e4cab@nixpkgs.nixlore.dev>
In-Reply-To: <562933@nixpkgs.nixlore.dev>
References: <562933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562933/commits/d3a6768e4cabc1ff20b09f7ecef2cef84498871d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../flutter/artifacts/fetch-artifacts.nix     | 22 ++++++++++++-------
 .../flutter/artifacts/prepare-artifacts.nix   |  4 ++++
 2 files changed, 18 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/compilers/flutter/artifacts/fetch-artifacts.nix b/pkgs/development/compilers/flutter/artifacts/fetch-artifacts.nix
index d2a3dd648160..efbd76a37af2 100644
--- a/pkgs/development/compilers/flutter/artifacts/fetch-artifacts.nix
+++ b/pkgs/development/compilers/flutter/artifacts/fetch-artifacts.nix
@@ -49,19 +49,25 @@ runCommand "flutter-artifacts-${flutterPlatform}-${systemPlatform}"
       unzip
     ];
 
-    NIX_FLUTTER_TOOLS_VM_OPTIONS = "--root-certs-file=${cacert}/etc/ssl/certs/ca-bundle.crt";
-    NIX_FLUTTER_OPERATING_SYSTEM =
-      {
-        "x86_64-linux" = "linux";
-        "aarch64-linux" = "linux";
-        "aarch64-darwin" = "macos";
-      }
-      .${systemPlatform};
+    strictDeps = true;
+
+    env = {
+      NIX_FLUTTER_TOOLS_VM_OPTIONS = "--root-certs-file=${cacert}/etc/ssl/certs/ca-bundle.crt";
+      NIX_FLUTTER_OPERATING_SYSTEM =
+        {
+          "x86_64-linux" = "linux";
+          "aarch64-linux" = "linux";
+          "aarch64-darwin" = "macos";
+        }
+        .${systemPlatform};
+    };
 
     outputHash = hash;
     outputHashMode = "recursive";
     outputHashAlgo = "sha256";
 
+    __structuredAttrs = true;
+
     passthru = {
       inherit flutterPlatform;
     };
diff --git a/pkgs/development/compilers/flutter/artifacts/prepare-artifacts.nix b/pkgs/development/compilers/flutter/artifacts/prepare-artifacts.nix
index 32931d4ac5a9..766b632b8dff 100644
--- a/pkgs/development/compilers/flutter/artifacts/prepare-artifacts.nix
+++ b/pkgs/development/compilers/flutter/artifacts/prepare-artifacts.nix
@@ -14,6 +14,8 @@
 
   autoPatchelfFlags = [ "--preserve-origin" ];
 
+  strictDeps = true;
+
   installPhase = ''
     runHook preInstall
 
@@ -23,6 +25,8 @@
 
     runHook postInstall
   '';
+
+  __structuredAttrs = true;
 }).overrideAttrs
   (
     if builtins.pathExists (./overrides + "/${src.flutterPlatform}.nix") then
