From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libcosmicAppHook: move dependencies not needed for darwin
Date: Fri, 05 Dec 2025 11:26:45 +0000
Message-ID: <468067.patch.d1caeb740cfd@nixpkgs.nixlore.dev>
In-Reply-To: <468067@nixpkgs.nixlore.dev>
References: <468067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468067/commits/d1caeb740cfddac2e110a89d01911eef891b65f6
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcosmicAppHook/package.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/li/libcosmicAppHook/package.nix b/pkgs/by-name/li/libcosmicAppHook/package.nix
index 150bfd679762..4fab332a538a 100644
--- a/pkgs/by-name/li/libcosmicAppHook/package.nix
+++ b/pkgs/by-name/li/libcosmicAppHook/package.nix
@@ -31,21 +31,19 @@ makeSetupHook {
   # ensure deps for linking below are available
   depsTargetTargetPropagated =
     assert (lib.assertMsg (!targetPackages ? raw) "libcosmicAppHook must be in nativeBuildInputs");
-    [
+    lib.optionals (!stdenv.hostPlatform.isDarwin) [
       libGL
       libxkbcommon
       xorg.libX11
       xorg.libXcursor
       xorg.libXi
       xorg.libxcb
-    ]
-    ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
       wayland
       vulkan-loader
     ];
 
   substitutions = {
-    fallbackXdgDirs =
+    fallbackXdgDirs = lib.optionalString (!stdenv.hostPlatform.isDarwin) (
       let
         fallbackThemes = runCommand "cosmic-fallback-themes" { } ''
           mkdir -p $out/share
@@ -54,14 +52,15 @@ makeSetupHook {
       in
       lib.makeSearchPath "share" (
         lib.optionals includeSettings [ fallbackThemes ] ++ [ targetPackages.cosmic-icons ]
-      );
+      )
+    );
     # Temporarily using RUSTFLAGS: https://github.com/NixOS/nixpkgs/issues/464392
     # See ./libcosmic-app-hook.sh
     # cargoLinkerVar = targetPackages.stdenv.hostPlatform.rust.cargoEnvVarTarget;
 
     # force linking for all libraries that may be dlopen'd by libcosmic/iced apps
     cargoLinkLibs = lib.escapeShellArgs (
-      [
+      lib.optionals (!stdenv.hostPlatform.isDarwin) [
         # for wgpu-hal
         "EGL"
         # for xkbcommon-dl
@@ -75,8 +74,6 @@ makeSetupHook {
         "Xi"
         # for x11rb
         "xcb"
-      ]
-      ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
         # for wgpu-hal, wayland-sys
         "wayland-client"
         # for wgpu-hal
