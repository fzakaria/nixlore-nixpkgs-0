From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sunshine: 2026.516.143833 -> 2026.914.233613
Date: Sat, 20 Jun 2026 03:50:15 +0000
Message-ID: <533497.patch.67d12d232283@nixpkgs.nixlore.dev>
In-Reply-To: <533497@nixpkgs.nixlore.dev>
References: <533497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533497/commits/67d12d2322836fc4b8a797c73033ee68ee948bed
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Morgan Helton <mhelton@devusb.us>
Signed-off-by: Anish Pallati <i@anish.land>
---
 nixos/tests/sunshine.nix             |  9 ++++++++-
 pkgs/by-name/su/sunshine/package.nix | 29 +++++++++++++++-------------
 2 files changed, 24 insertions(+), 14 deletions(-)

diff --git a/nixos/tests/sunshine.nix b/nixos/tests/sunshine.nix
index 80f8e96b89eb..223b62136968 100644
--- a/nixos/tests/sunshine.nix
+++ b/nixos/tests/sunshine.nix
@@ -29,6 +29,7 @@
 
       environment.systemPackages = with pkgs; [
         gxmessage
+        jq
       ];
 
     };
@@ -65,7 +66,13 @@
     moonlight.wait_for_console_text("Executing request.*pair")
 
     # respond to pairing request from sunshine
-    sunshine.succeed("curl --fail --insecure -u sunshine:sunshine -H 'Content-Type: application/json' -d '{\"pin\":\"1234\",\"name\":\"sunshine\"}' https://localhost:47990/api/pin")
+    pairing_id = sunshine.wait_until_succeeds(
+        "curl --fail --insecure -u sunshine:sunshine https://localhost:47990/api/pin | jq -er '.pairings[0].id'",
+        timeout=30,
+    ).strip()
+    sunshine.succeed(
+        f"curl --fail --insecure -u sunshine:sunshine -H 'Content-Type: application/json' -d '{{\"pairing_id\":\"{pairing_id}\",\"pin\":\"1234\",\"name\":\"sunshine\"}}' https://localhost:47990/api/pin | jq -e '.status == true'"
+    )
 
     # wait until pairing is complete
     moonlight.wait_for_console_text("Executing request.*phrase=pairchallenge")
diff --git a/pkgs/by-name/su/sunshine/package.nix b/pkgs/by-name/su/sunshine/package.nix
index bfc646fa8a23..dd2de603031b 100644
--- a/pkgs/by-name/su/sunshine/package.nix
+++ b/pkgs/by-name/su/sunshine/package.nix
@@ -47,7 +47,7 @@
   svt-av1,
   shaderc,
   vulkan-loader,
-  libappindicator,
+  qt6,
   libnotify,
   pipewire,
   miniupnpc,
@@ -69,7 +69,7 @@ let
   # a fixed-output derivation and point cmake at it via FFMPEG_PREPARED_BINARIES.
   # The tag must match the commit of the third-party/build-deps submodule pinned
   # in the Sunshine release.
-  buildDepsTag = "v2026.516.30821";
+  buildDepsTag = "v2026.910.121303";
   ffmpegArch =
     {
       x86_64-linux = "Linux-x86_64";
@@ -86,9 +86,9 @@ let
     # unlike the empty-hash trick).
     hash =
       {
-        x86_64-linux = "sha256-VT+4qP2FaizCoIBBbBkzbYw4YOvGhuBUoZxWL0IYVZo=";
-        aarch64-linux = "sha256-X5v/GsJy8G3/LHW/8s0VAS0Vegr7JhZSqYotXL/s81o=";
-        aarch64-darwin = "sha256-xkfwLJgb7uz1H7mJrQFW79w2T/T/Zv7biXlvXz5UvXc=";
+        x86_64-linux = "sha256-1S57XfkJa+qEYQLmifWyT9ul0SASFhSk1lkk2timnOY=";
+        aarch64-linux = "sha256-1HnlNem4AbcJkhZA8x5hC1/4cCqL8bJDjXNkHCI5IYw=";
+        aarch64-darwin = "sha256-jtBnSo0rn0VCnbfB90by1iBE4zvmtE86Wz2x+PolGmw=";
       }
       .${stdenv.hostPlatform.system};
   };
@@ -96,7 +96,7 @@ let
 in
 stdenv'.mkDerivation (finalAttrs: {
   pname = "sunshine";
-  version = "2026.516.143833";
+  version = "2026.914.233613";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -105,15 +105,14 @@ stdenv'.mkDerivation (finalAttrs: {
     owner = "LizardByte";
     repo = "Sunshine";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3yuhOyW1Rqz4ddZ40z2ZzpAReZQFva0SL595XrnFB60=";
+    hash = "sha256-HqbswLvX/UiY3nOwxSesBMqnFAF0zKP1ueE6PwDtTNs=";
     fetchSubmodules = true;
   };
 
-  # build webui
   ui = buildNpmPackage {
     inherit (finalAttrs) src version;
     pname = "sunshine-ui";
-    npmDepsHash = "sha256-YnNnuAdj/S5LGNytqIsmCApIec8DTWKF6VIJ7AXUctU=";
+    npmDepsHash = "sha256-/uY+zvYxQG0Yb8kygwF48YfS+Km0bcQBW4poaqkeJXs=";
 
     installPhase = ''
       runHook preInstall
@@ -168,6 +167,7 @@ stdenv'.mkDerivation (finalAttrs: {
   ++ lib.optionals isLinux [
     wayland-scanner
     shaderc # provides glslc, needed at configure time for shader compilation
+    qt6.wrapQtAppsHook
     # Avoid fighting upstream's usage of vendored ffmpeg libraries
     autoPatchelfHook
   ]
@@ -218,7 +218,8 @@ stdenv'.mkDerivation (finalAttrs: {
     svt-av1
     vulkan-loader
     pipewire
-    libappindicator
+    qt6.qtbase
+    qt6.qtsvg
     libnotify
   ]
   ++ lib.optionals cudaSupport [
@@ -295,10 +296,12 @@ stdenv'.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  # allow Sunshine to find libvulkan
-  postFixup = lib.optionalString cudaSupport ''
+  dontWrapQtApps = true;
+
+  postFixup = lib.optionalString isLinux ''
     wrapProgram $out/bin/sunshine \
-      --set LD_LIBRARY_PATH ${lib.makeLibraryPath [ vulkan-loader ]}
+      "''${qtWrapperArgs[@]}" \
+      ${lib.optionalString cudaSupport "--set LD_LIBRARY_PATH ${lib.makeLibraryPath [ vulkan-loader ]}"}
   '';
 
   doInstallCheck = isLinux;
