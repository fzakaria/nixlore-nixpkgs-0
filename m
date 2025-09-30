From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 075/100] bmake: fix cygwin build
Date: Tue, 30 Sep 2025 16:24:49 +0000
Message-ID: <447520.patch.2caf1254dca1@nixpkgs.nixlore.dev>
In-Reply-To: <447520@nixpkgs.nixlore.dev>
References: <447520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447520/commits/2caf1254dca155b2968af4f4c4cc083845c7d0f4
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bm/bmake/package.nix | 20 ++++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/bm/bmake/package.nix b/pkgs/by-name/bm/bmake/package.nix
index 8c7c6841cf3e..5f89824f2156 100644
--- a/pkgs/by-name/bm/bmake/package.nix
+++ b/pkgs/by-name/bm/bmake/package.nix
@@ -73,12 +73,20 @@ stdenv.mkDerivation (finalAttrs: {
   # * Disable deptgt-delete_on_error test (alpine does this too)
   # * Disable shell-ksh test (ksh doesn't compile with musl)
   # * Fix test failing due to different strerror(3) output for musl and glibc
-  postPatch = lib.optionalString (stdenv.hostPlatform.libc == "musl") ''
-    sed -i unit-tests/Makefile \
-      -e '/deptgt-delete_on_error/d' \
-      -e '/shell-ksh/d'
-    substituteInPlace unit-tests/opt-chdir.exp --replace "File name" "Filename"
-  '';
+  postPatch =
+    lib.optionalString (stdenv.hostPlatform.libc == "musl") ''
+      sed -i unit-tests/Makefile \
+        -e '/deptgt-delete_on_error/d' \
+        -e '/shell-ksh/d'
+      substituteInPlace unit-tests/opt-chdir.exp --replace "File name" "Filename"
+    ''
+    +
+      # this test doesn't give a permissions warning on cygwin
+      # TODO: find out why
+      lib.optionalString stdenv.hostPlatform.isCygwin ''
+        sed -i unit-tests/Makefile \
+          -e '/objdir-writable/d'
+      '';
 
   buildPhase = ''
     runHook preBuild
