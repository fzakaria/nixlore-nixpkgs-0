From: "spacedough" <89592395+spacedough@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nuclear: 0.6.48 -> 1.58.0
Date: Mon, 07 Dec 2026 23:03:41 +0000
Message-ID: <598993.patch.f70e66e8b1b7@nixpkgs.nixlore.dev>
In-Reply-To: <598993@nixpkgs.nixlore.dev>
References: <598993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598993/commits/f70e66e8b1b7766a166e5876bcdc99ed6e6bf60e
X-GitHub-Login: spacedough
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream rewrote the application (now "Nuclear Player", Tauri-based) and
moved releases to the `player@<version>` tag scheme with new asset names,
so the old `v<version>` AppImage no longer exists.

Carry the packaging from #586518 forward: track the new tag and asset
naming, update the homepage, and keep the runtime fixes for the bundled
GLib (unset GIO_EXTRA_MODULES, provide libgpg-error, drop nixpkgs'
GStreamer plugins). Declare sourceProvenance, as this wraps a prebuilt
binary.

Upstream release notes: https://github.com/nukeop/nuclear/releases/tag/player%401.58.0
Previous packaging work: https://github.com/NixOS/nixpkgs/pull/586518

Co-authored-by: Dev380 <49997896+Dev380@users.noreply.github.com>
Assisted-by: opencode (DeepSeek V4.1 Flash Free)
---
 pkgs/by-name/nu/nuclear/package.nix | 43 ++++++++++++++++++++++-------
 1 file changed, 33 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/nu/nuclear/package.nix b/pkgs/by-name/nu/nuclear/package.nix
index 72657b0cbe79..28996bc3ebe1 100644
--- a/pkgs/by-name/nu/nuclear/package.nix
+++ b/pkgs/by-name/nu/nuclear/package.nix
@@ -2,30 +2,53 @@
   appimageTools,
   lib,
   fetchurl,
+  makeWrapper,
 }:
 appimageTools.wrapType2 (finalAttrs: {
   pname = "nuclear";
-  version = "0.6.48";
+  version = "1.58.0";
   src = fetchurl {
     # Nuclear currently only publishes AppImage releases for x86_64, which is hardcoded in
-    # the package name. We also hardcode the host arch in the release name, but should upstream
-    # provide more arches, we should use stdenv.hostPlatform to determine the arch and choose
-    # source URL accordingly.
-    url = "https://github.com/nukeop/nuclear/releases/download/v${finalAttrs.version}/${finalAttrs.pname}-v${finalAttrs.version}-x86_64.AppImage";
-    hash = "sha256-k3qGWPn+O4kazsrrZAYHIvSrrix9LNnnJgZGJqlJbJE=";
+    # the release asset name. We also hardcode the host arch in the release name, but should
+    # upstream provide more arches, we should use stdenv.hostPlatform to determine the arch
+    # and choose the source URL accordingly.
+    url = "https://github.com/nukeop/nuclear/releases/download/player@${finalAttrs.version}/Nuclear_${finalAttrs.version}_amd64.AppImage";
+    hash = "sha256-QwWmv/1FtCM+08FBHBr7nGFAtEmO2o3f0z3cWpNN/Js=";
   };
 
+  nativeBuildInputs = [ makeWrapper ];
+
   extraInstallCommands = ''
-    install -m 444 -D ${finalAttrs.contents}/${finalAttrs.pname}.desktop -t $out/share/applications
-    substituteInPlace $out/share/applications/${finalAttrs.pname}.desktop \
-      --replace-fail 'Exec=AppRun' 'Exec=${finalAttrs.pname}'
+    install -m 444 -D ${finalAttrs.contents}/Nuclear.desktop -t $out/share/applications
+    substituteInPlace $out/share/applications/Nuclear.desktop \
+      --replace-fail 'Exec=nuclear-music-player' 'Exec=${finalAttrs.pname}'
     cp -r ${finalAttrs.contents}/usr/share/icons $out/share
+
+    # The AppImage bundles its own GLib (2.72), which cannot load GIO modules built
+    # against the much newer GLib in nixpkgs. NixOS' dconf, gvfs and glib-networking
+    # modules are all exported through GIO_EXTRA_MODULES, so they leak into the
+    # AppImage's environment and fail to load. Drop it and rely on the modules the
+    # AppImage ships instead, which are built against its own GLib.
+    wrapProgram $out/bin/${finalAttrs.pname} --unset GIO_EXTRA_MODULES
+  '';
+
+  # The bundled libsecret/libgcrypt need libgpg-error, which upstream does not ship.
+  extraPkgs = pkgs: [ pkgs.libgpg-error ];
+
+  # buildFHSEnv puts nixpkgs' GStreamer plugin directory at the front of
+  # GST_PLUGIN_SYSTEM_PATH_1_0, so WebKit's helper processes scan it alongside the
+  # AppImage's own plugins. The AppImage bundles GStreamer 1.20 against GLib 2.72,
+  # while nixpkgs' plugins need 1.28/GLib 2.88, so every one of them fails to load
+  # with an undefined symbol. Drop them; only the bundled plugins can be used.
+  extraBuildCommands = ''
+    rm -rf $out/usr/lib64/gstreamer-1.0
   '';
 
   meta = {
     description = "Streaming music player that finds free music for you";
-    homepage = "https://nuclear.js.org/";
+    homepage = "https://nuclearplayer.com";
     license = lib.licenses.agpl3Plus;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
     maintainers = [ lib.maintainers.NotAShelf ];
     platforms = [ "x86_64-linux" ];
     mainProgram = "nuclear";
