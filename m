From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elfutils: 0.193 -> 0.194
Date: Sun, 26 Oct 2025 15:57:33 +0000
Message-ID: <455918.patch.ed2347dcec2b@nixpkgs.nixlore.dev>
In-Reply-To: <455918@nixpkgs.nixlore.dev>
References: <455918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455918/commits/ed2347dcec2b06fa1683c69160bb3202dac43f1a
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://www.mail-archive.com/elfutils-devel@sourceware.org/msg08584.html
---
 pkgs/by-name/el/elfutils/package.nix | 24 ++----------------------
 1 file changed, 2 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/el/elfutils/package.nix b/pkgs/by-name/el/elfutils/package.nix
index 9b69efdc42de..db1c0b053bd0 100644
--- a/pkgs/by-name/el/elfutils/package.nix
+++ b/pkgs/by-name/el/elfutils/package.nix
@@ -28,11 +28,11 @@
 # TODO: Look at the hardcoded paths to kernel, modules etc.
 stdenv.mkDerivation rec {
   pname = "elfutils";
-  version = "0.193";
+  version = "0.194";
 
   src = fetchurl {
     url = "https://sourceware.org/elfutils/ftp/${version}/${pname}-${version}.tar.bz2";
-    hash = "sha256-eFf0S2JPTY1CHfhRqq57FALP5rzdLYBJ8V/AfT3edjU=";
+    hash = "sha256-CeL/Az05uqiziKLX+8U5C/3pmuO3xnx9qvdDP7zw8B4=";
   };
 
   patches = [
@@ -110,18 +110,6 @@ stdenv.mkDerivation rec {
 
   hardeningDisable = [ "strictflexarrays3" ];
 
-  # build elfutils out-of-source-tree to avoid ./stack inclusion
-  # as a c++ header on libc++: https://sourceware.org/PR33103
-  preConfigure =
-    if (stdenv.targetPlatform.useLLVM or false) then
-      ''
-        mkdir build-tree
-        cd build-tree
-      ''
-    else
-      null;
-  configureScript = if (stdenv.targetPlatform.useLLVM or false) then "../configure" else null;
-
   configureFlags = [
     "--program-prefix=eu-" # prevent collisions with binutils
     "--enable-deterministic-archives"
@@ -146,14 +134,6 @@ stdenv.mkDerivation rec {
     && (stdenv.hostPlatform == stdenv.buildPlatform);
   doInstallCheck = !stdenv.hostPlatform.isMusl && (stdenv.hostPlatform == stdenv.buildPlatform);
 
-  preCheck = ''
-    # Workaround lack of rpath linking:
-    #   ./dwarf_srclang_check: error while loading shared libraries:
-    #     libelf.so.1: cannot open shared object file: No such file or directory
-    # Remove once https://sourceware.org/PR32929 is fixed.
-    export LD_LIBRARY_PATH="$PWD/libelf:$LD_LIBRARY_PATH"
-  '';
-
   passthru.updateScript = gitUpdater {
     url = "https://sourceware.org/git/elfutils.git";
     rev-prefix = "elfutils-";
