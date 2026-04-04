From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] devenv: fix build with lowdown 3.0
Date: Sat, 04 Apr 2026 15:23:15 +0000
Message-ID: <506656.patch.68e77efe98d4@nixpkgs.nixlore.dev>
In-Reply-To: <506656@nixpkgs.nixlore.dev>
References: <506656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506656/commits/68e77efe98d409641a4e25266914d225cd879798
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The devenv nix fork (2.32-based) uses LOWDOWN_TERM_NORELLINK which was
removed in lowdown 3.0. Apply the upstream compatibility patch via
applyPatches to avoid the +N version suffix that appendPatches adds,
which breaks devenv's nix-bindings-store build script.
---
 pkgs/by-name/de/devenv/package.nix | 30 ++++++++++++++++++++++--------
 1 file changed, 22 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/de/devenv/package.nix b/pkgs/by-name/de/devenv/package.nix
index 170f35405d86..7611f1780f6d 100644
--- a/pkgs/by-name/de/devenv/package.nix
+++ b/pkgs/by-name/de/devenv/package.nix
@@ -2,6 +2,8 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
+  applyPatches,
   gitMinimal,
   makeBinaryWrapper,
   installShellFiles,
@@ -27,18 +29,30 @@ let
   devenvNixVersion = "2.32";
   devenvNixRev = "e127c1c94cefe02d8ca4cca79ef66be4c527510e";
 
-  nix_components =
-    (nixVersions.nixComponents_git.overrideSource (fetchFromGitHub {
+  devenvNixSrc = applyPatches {
+    name = "devenv-nix-${devenvNixVersion}-source";
+    src = fetchFromGitHub {
       owner = "cachix";
       repo = "nix";
       rev = devenvNixRev;
       hash = "sha256-MRNVInSmvhKIg3y0UdogQJXe+omvKijGszFtYpd5r9k=";
-    })).overrideScope
-      (
-        finalScope: prevScope: {
-          version = devenvNixVersion;
-        }
-      );
+    };
+    patches = [
+      # Lowdown 3.0 compatibility; devenv's nix fork (2.32-based) predates
+      # the upstream fix.
+      (fetchpatch {
+        name = "nix-lowdown-3.0-support.patch";
+        url = "https://github.com/NixOS/nix/commit/472c35c561bd9e8db1465e0677f1efe2cb88c568.patch";
+        hash = "sha256-ZCQgI/euBN8t9rgdCsGRgrcEWG3T5MUc+bQc4tIcHuI=";
+      })
+    ];
+  };
+
+  nix_components = (nixVersions.nixComponents_git.overrideSource devenvNixSrc).overrideScope (
+    finalScope: prevScope: {
+      version = devenvNixVersion;
+    }
+  );
 in
 rustPlatform.buildRustPackage {
   pname = "devenv";
