From: "Alex Neargarder" <alexneargarder@yahoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sourcegit: add libGL to runtimeDeps
Date: Sun, 22 Feb 2026 09:42:34 +0000
Message-ID: <492985.patch.734655046368@nixpkgs.nixlore.dev>
In-Reply-To: <492985@nixpkgs.nixlore.dev>
References: <492985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492985/commits/734655046368ddfaf42228a7f996bc1d63019b51
X-GitHub-Login: alexneargarder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without libGL, Avalonia can't load libGL.so/libGLX.so and falls back to
software Skia rendering, which causes a lot of UI lag that scales with window
size.
---
 pkgs/by-name/so/sourcegit/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/so/sourcegit/package.nix b/pkgs/by-name/so/sourcegit/package.nix
index e71bee15ac31..c172e11f4501 100644
--- a/pkgs/by-name/so/sourcegit/package.nix
+++ b/pkgs/by-name/so/sourcegit/package.nix
@@ -8,6 +8,7 @@
   makeDesktopItem,
   libicns,
 
+  libGL,
   libxcursor,
   libxext,
   libxi,
@@ -53,8 +54,10 @@ buildDotnetModule (finalAttrs: {
 
   # these are dlopen-ed at runtime
   # libxi is needed for right-click support
+  # libGL is needed for GPU-accelerated rendering (without it, Avalonia falls back to software rendering)
   # not sure about what the other ones are needed for, but I'll include them anyways
   runtimeDeps = [
+    libGL
     libxcursor
     libxext
     libxi
