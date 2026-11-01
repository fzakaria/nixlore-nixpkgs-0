From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghostty: move libghostty-vt to a separate output instead of removing it
Date: Sun, 01 Nov 2026 21:22:11 +0000
Message-ID: <581938.patch.2c4086c6448c@nixpkgs.nixlore.dev>
In-Reply-To: <581938@nixpkgs.nixlore.dev>
References: <581938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581938/commits/2c4086c6448c67eaafec504dd3f2f11b3b0845d0
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/ghostty/package.nix | 20 +++++++++-----------
 1 file changed, 9 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/gh/ghostty/package.nix b/pkgs/by-name/gh/ghostty/package.nix
index 70a3fc20e7e7..f8bf92e8b967 100644
--- a/pkgs/by-name/gh/ghostty/package.nix
+++ b/pkgs/by-name/gh/ghostty/package.nix
@@ -42,6 +42,8 @@ stdenv.mkDerivation (finalAttrs: {
     "shell_integration"
     "terminfo"
     "vim"
+    "lib"
+    "dev"
   ];
 
   src = fetchFromGitHub {
@@ -124,18 +126,9 @@ stdenv.mkDerivation (finalAttrs: {
     fontDirectories = [ ];
   };
 
-  # FIXME: Ghostty currently unconditionally builds libghostty-vt,
-  # even though that should really be built as its own package.
-  # Having the libghostty-vt binaries around also bloats our runtime
-  # closure immensely (from ~1 GiB to ~1.8 GiB) since the static library
-  # references glibc.dev, the Zig compiler and the dependency cache.
-  #
-  # The GUI app doesn't need any of this so we just nuke all -vt related
-  # output files for now.
   postInstall = ''
-    rm -r $out/include/ghostty/{vt.h,vt}
-    rm $out/lib/libghostty-vt.*
-    rm $out/share/pkgconfig/libghostty-vt*.pc
+    moveToOutput "lib/*.so*" "$lib"
+    moveToOutput "lib/*.a" "$dev"
   '';
 
   /**
@@ -178,6 +171,11 @@ stdenv.mkDerivation (finalAttrs: {
 
     substituteInPlace $out/share/applications/com.mitchellh.ghostty.desktop \
       --replace-fail "Exec=$out/bin/ghostty" "Exec=ghostty"
+
+    substituteInPlace "$dev/share/pkgconfig/libghostty-vt.pc" \
+      --replace-fail "$out" "$lib"
+    substituteInPlace "$dev/share/pkgconfig/libghostty-vt-static.pc" \
+      --replace-fail "$out" "$dev"
   '';
 
   nativeInstallCheckInputs = [
