From: "ReStranger" <restranger@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] pi-coding-agent: fix clipboard support on Linux
Date: Mon, 31 Aug 2026 21:46:45 +0000
Message-ID: <558575.patch.a15c220eae4f@nixpkgs.nixlore.dev>
In-Reply-To: <558575@nixpkgs.nixlore.dev>
References: <558575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558575/commits/a15c220eae4fbf20fd3923199d147d15acdc27ea
X-GitHub-Login: ReStranger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add wl-clipboard and xclip to wrapped PATH on Linux so that clipboard
operations (copy and paste in TUI) work out of the box.
---
 pkgs/by-name/pi/pi-coding-agent/package.nix | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pi/pi-coding-agent/package.nix b/pkgs/by-name/pi/pi-coding-agent/package.nix
index 061a733f4736..83bcaa7da624 100644
--- a/pkgs/by-name/pi/pi-coding-agent/package.nix
+++ b/pkgs/by-name/pi/pi-coding-agent/package.nix
@@ -8,7 +8,10 @@
   writableTmpDirAsHomeHook,
   ripgrep,
   fd,
+  wl-clipboard,
+  xclip,
   makeBinaryWrapper,
+  stdenvNoCC,
   bun,
 }:
 buildNpmPackage (finalAttrs: {
@@ -114,10 +117,16 @@ buildNpmPackage (finalAttrs: {
 
   postFixup = ''
     wrapProgram $out/bin/pi --prefix PATH : ${
-      lib.makeBinPath [
-        ripgrep
-        fd
-      ]
+      lib.makeBinPath (
+        [
+          ripgrep
+          fd
+        ]
+        ++ lib.optionals stdenvNoCC.hostPlatform.isLinux [
+          wl-clipboard
+          xclip
+        ]
+      )
     } \
       --set PI_PACKAGE_DIR $out/share/pi \
       --set-default PI_SKIP_VERSION_CHECK 1 \
