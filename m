From: "Emily" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] chromium, electron-source.electron_45: fix gnrt build
Date: Wed, 18 Nov 2026 01:14:29 +0000
Message-ID: <589711.patch.a3af1eae114b@nixpkgs.nixlore.dev>
In-Reply-To: <589711@nixpkgs.nixlore.dev>
References: <589711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589711/commits/a3af1eae114badc1a2e74d115a8bdee8e276817c
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Workaround different format of info.json for chromium and electron.

(cherry picked from commit 89e5d7e6b676b193862a7131df11639c5762340f)
---
 pkgs/applications/networking/browsers/chromium/common.nix | 7 +++++--
 pkgs/development/tools/electron/common.nix                | 5 ++++-
 2 files changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index e86f53a59451..4c84dfc97566 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -267,8 +267,11 @@ let
     pname = "gnrt";
     version = "0-unstable";
 
-    src = chromiumDeps."src";
-    sourceRoot = "tools/crates/gnrt";
+    # TODO: Rework how chromium and electron pass src to gnrt or offload gnrt entirely
+    src = upstream-info.gclientDeps."src".path or chromiumDeps."src";
+    sourceRoot =
+      lib.optionalString (!finalAttrs.src.unpack or false) "${finalAttrs.src.name}/"
+      + "tools/crates/gnrt";
 
     # -vendor-staging does not inherit zstd from top-level, so we need
     # to use rustPlatform.fetchCargoVendor despite rustPlatform.buildRustPackage
diff --git a/pkgs/development/tools/electron/common.nix b/pkgs/development/tools/electron/common.nix
index 79669209f692..63479ed0a448 100644
--- a/pkgs/development/tools/electron/common.nix
+++ b/pkgs/development/tools/electron/common.nix
@@ -25,9 +25,12 @@
 let
   gclientDeps = gclient2nix.importGclientDeps info.deps;
   yarn-berry = yarn-berry_4;
+  upstream-info = info.chromium // {
+    inherit gclientDeps;
+  };
 in
 
-((chromium.override { upstream-info = info.chromium; }).mkDerivation (base: {
+((chromium.override { inherit upstream-info; }).mkDerivation (base: {
   packageName = "electron";
   inherit (info) version;
 
