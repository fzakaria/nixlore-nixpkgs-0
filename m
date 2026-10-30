From: "Jin" <JinRMoriarty@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] motrix: 1.8.19 -> 2.1.1
Date: Fri, 30 Oct 2026 02:57:39 +0000
Message-ID: <580786.patch.9ee671a9469d@nixpkgs.nixlore.dev>
In-Reply-To: <580786@nixpkgs.nixlore.dev>
References: <580786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580786/commits/9ee671a9469d9e19bf944dd376573e1405ed4111
X-GitHub-Login: tbontb-iaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream 2.x is a rewrite with a new profile layout and a new engine database
schema. The release assets are also renamed to per-architecture AppImages, so
select the source by host platform and add aarch64-linux support.

https://github.com/agalwood/Motrix/releases/tag/v2.1.1
https://github.com/agalwood/Motrix/blob/v2.1.1/docs/legacy-migration.md

Assisted-by: omp (deepseek-v4.1-flash)
---
 doc/release-notes/rl-2611.section.md |  7 ++++++
 pkgs/by-name/mo/motrix/package.nix   | 37 ++++++++++++++++++++++------
 2 files changed, 37 insertions(+), 7 deletions(-)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 31a998b49a2b..5be900818e69 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -29,6 +29,13 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- `motrix` has been updated from 1.8.19 to 2.1.1, which is an upstream rewrite with a new
+  profile and a new engine database schema. Existing Motrix 1.x downloads are not taken
+  over automatically; import them with the built-in Migration Assistant. Back up the old
+  profile and the engine database first, because older engines cannot open the new
+  schema. See the [upstream migration guide](https://github.com/agalwood/Motrix/blob/v2.1.1/docs/legacy-migration.md)
+  for details.
+
 - `roadrunner` has been updated from 2025.1.15 to 3.0.0, which contains several breaking changes:
   - Middleware in `http.middleware` now run left to right; reverse the list to keep the previous order.
   - The Zipkin tracing exporter has been removed; use OTLP.
diff --git a/pkgs/by-name/mo/motrix/package.nix b/pkgs/by-name/mo/motrix/package.nix
index be3987d1bde8..035f3c0aba95 100644
--- a/pkgs/by-name/mo/motrix/package.nix
+++ b/pkgs/by-name/mo/motrix/package.nix
@@ -1,29 +1,52 @@
 {
   lib,
+  stdenvNoCC,
   appimageTools,
   fetchurl,
 }:
-appimageTools.wrapType2 (finalAttrs: {
+let
   pname = "motrix";
-  version = "1.8.19";
-  src = fetchurl {
-    url = "https://github.com/agalwood/Motrix/releases/download/v${finalAttrs.version}/Motrix-${finalAttrs.version}.AppImage";
-    hash = "sha256-oSO+VH3bZcjnXjECqZgOmsvlOONbfgOq50qVLvHdKfo=";
+  version = "2.1.1";
+
+  # Upstream publishes one AppImage per architecture, so the source and its hash
+  # are selected per host platform and both entries have to be bumped together.
+  sources = {
+    x86_64-linux = fetchurl {
+      url = "https://github.com/agalwood/Motrix/releases/download/v${version}/Motrix-${version}-x86_64.AppImage";
+      hash = "sha256-6d1KzUNvX5USe+1qeXU1f9UTiHYRqIucoLItDNMZsJI=";
+    };
+    aarch64-linux = fetchurl {
+      url = "https://github.com/agalwood/Motrix/releases/download/v${version}/Motrix-${version}-arm64.AppImage";
+      hash = "sha256-i9OtEKP0Xr2iY89W1nVMCVJO60QWJky28SRNFk0Sjoc=";
+    };
   };
+in
+appimageTools.wrapType2 (finalAttrs: {
+  inherit pname version;
+
+  src =
+    sources.${stdenvNoCC.hostPlatform.system}
+      or (throw "${pname} is not available on ${stdenvNoCC.hostPlatform.system}");
 
   extraInstallCommands = ''
     install -Dm 444 ${finalAttrs.contents}/${finalAttrs.pname}.desktop -t $out/share/applications
     cp -r ${finalAttrs.contents}/usr/share/icons $out/share
 
     substituteInPlace $out/share/applications/${finalAttrs.pname}.desktop \
-      --replace 'Exec=AppRun' 'Exec=${finalAttrs.pname}'
+      --replace-fail 'Exec=AppRun' 'Exec=${finalAttrs.pname}'
   '';
 
   meta = {
     description = "Full-featured download manager";
     homepage = "https://motrix.app";
+    changelog = "https://github.com/agalwood/Motrix/releases/tag/v${version}";
+    # The project code is MIT, but the bundled image assets are explicitly not
+    # covered by it, see THIRD_PARTY_NOTICES.md in the upstream repository.
     license = lib.licenses.mit;
-    platforms = [ "x86_64-linux" ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     maintainers = [ ];
     mainProgram = "motrix";
