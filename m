From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gst_all_1.gst-devtools: add missing zstd dependency
Date: Thu, 29 Oct 2026 17:08:52 +0000
Message-ID: <580597.patch.47ef7c8cab21@nixpkgs.nixlore.dev>
In-Reply-To: <580597@nixpkgs.nixlore.dev>
References: <580597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580597/commits/47ef7c8cab21400cc37e0ff94fb521f43eda4c74
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably fallout from https://github.com/NixOS/nixpkgs/pull/537108.
---
 pkgs/development/libraries/gstreamer/devtools/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/gstreamer/devtools/default.nix b/pkgs/development/libraries/gstreamer/devtools/default.nix
index 4a197c8cd8e6..e284077364e8 100644
--- a/pkgs/development/libraries/gstreamer/devtools/default.nix
+++ b/pkgs/development/libraries/gstreamer/devtools/default.nix
@@ -16,6 +16,7 @@
   rustc,
   cargo,
   json-glib,
+  zstd,
   # Checks meson.is_cross_build(), so even canExecute isn't enough.
   enableDocumentation ? stdenv.hostPlatform == stdenv.buildPlatform,
   hotdoc,
@@ -74,6 +75,7 @@ stdenv.mkDerivation (finalAttrs: {
     cairo
     python3
     json-glib
+    zstd
   ]
   ++ lib.optionals (stdenv.hostPlatform.isDarwin) [
     apple-sdk_gstreamer
