From: =?utf-8?q?Stefan_N=C3=BCrnberger?= <stefan.nuernberger@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-tauri: gst-plugin has a new home
Date: Tue, 06 Oct 2026 17:36:50 +0000
Message-ID: <570953.patch.f5c0cc50d8d9@nixpkgs.nixlore.dev>
In-Reply-To: <570953@nixpkgs.nixlore.dev>
References: <570953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570953/commits/f5c0cc50d8d97c85db2366e1dd69a5b3cee0e324
X-GitHub-Login: snue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-tauri/gst-plugin.nix | 21 +++++++++------------
 1 file changed, 9 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-tauri/gst-plugin.nix b/pkgs/by-name/ca/cargo-tauri/gst-plugin.nix
index 1145c9531c85..eab075081b9a 100644
--- a/pkgs/by-name/ca/cargo-tauri/gst-plugin.nix
+++ b/pkgs/by-name/ca/cargo-tauri/gst-plugin.nix
@@ -8,20 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tauri-asset-gst-plugin";
-  version = "0.1.0";
+  version = "0.0.1";
 
-  # From upstream PR https://github.com/tauri-apps/tauri/pull/14402
   src = fetchFromGitHub {
-    owner = "aaalloc";
-    repo = "tauri";
-    rev = "bc502b45a6995aab5687ce3e50b3d218ca5ee105";
-    hash = "sha256-H27n2rsqmGbk7ru8K7LhEvvftpz6mxgTow/18SpQn1Q=";
+    owner = "tauri-apps";
+    repo = "tauri-gstreamer-plugin";
+    tag = "gst-plugin-tauri-v${finalAttrs.version}";
+    hash = "sha256-bn2CnMRIjgLytO0bHMoKnU/gnqfF8ye8fZPrRHibjwE=";
   };
 
-  cargoHash = "sha256-n9CZ92ezRP9i4JpARwLpW4KIo9/6cB481YuG3qN1BKo=";
-
-  cargoBuildFlags = [ "--package tauri-asset-gst-plugin" ];
-  cargoTestFlags = finalAttrs.cargoBuildFlags;
+  cargoHash = "sha256-b0RcECJglSrjPe1FdSVUviaHIpoo89RkKRGXjLKAWJE=";
 
   nativeBuildInputs = [
     pkg-config
@@ -29,6 +25,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [
     gst_all_1.gstreamer
+    gst_all_1.gst-plugins-base
   ];
 
   postInstall = ''
@@ -37,8 +34,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   '';
 
   meta = {
-    description = "GStreamer plugin to handle the tauri asset:// protocol";
-    homepage = "https://github.com/tauri-apps/tauri/pull/14402";
+    description = "GStreamer plugin to support media playback via Tauri's asset:// protocol";
+    homepage = "https://github.com/tauri-apps/tauri-gstreamer-plugin/";
     license = [
       lib.licenses.mit
       lib.licenses.asl20
