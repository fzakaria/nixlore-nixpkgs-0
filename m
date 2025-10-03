From: "lunik1" <ch.gpg@themaw.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] emacs: disable gc mark trace by default
Date: Fri, 03 Oct 2025 10:54:58 +0000
Message-ID: <448201.patch.668f710aee92@nixpkgs.nixlore.dev>
In-Reply-To: <448201@nixpkgs.nixlore.dev>
References: <448201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448201/commits/668f710aee9221e2fdf5756b83bd9dc44ac205e0
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This speeds up garbage collection by ~5%[1] but makes it harder to find
GC-related bugs.

[1] emacs NEWS.30
---
 pkgs/applications/editors/emacs/make-emacs.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
index f1505d45f4f9..9205cae9bf2e 100644
--- a/pkgs/applications/editors/emacs/make-emacs.nix
+++ b/pkgs/applications/editors/emacs/make-emacs.nix
@@ -74,6 +74,7 @@
   withCairo ? withX,
   withCsrc ? true,
   withDbus ? stdenv.hostPlatform.isLinux,
+  withGcMarkTrace ? false, # increase gc performance for reduced debugability
   withGTK3 ? withPgtk && !noGui,
   withGlibNetworking ? withPgtk || withGTK3 || (withX && withXwidgets),
   withGpm ? stdenv.hostPlatform.isLinux,
@@ -408,6 +409,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.withFeature withNS "ns")
   ]
   ++ [
+    (lib.enableFeature withGcMarkTrace "gc-mark-trace")
     (lib.withFeature withCompressInstall "compress-install")
     (lib.withFeature withToolkitScrollBars "toolkit-scroll-bars")
     (lib.withFeature withNativeCompilation "native-compilation")
