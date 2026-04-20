From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/31] linuxPackages.ply: switch to `_7zz`
Date: Mon, 20 Apr 2026 18:54:37 +0000
Message-ID: <511832.patch.3f007ea2d117@nixpkgs.nixlore.dev>
In-Reply-To: <511832@nixpkgs.nixlore.dev>
References: <511832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511832/commits/3f007ea2d1172f067170e2eaa76b8e6ed1f24cfd
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/ply/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/ply/default.nix b/pkgs/os-specific/linux/ply/default.nix
index 9da2d9be9d7b..38ee832bf835 100644
--- a/pkgs/os-specific/linux/ply/default.nix
+++ b/pkgs/os-specific/linux/ply/default.nix
@@ -6,7 +6,7 @@
   autoreconfHook,
   bison,
   flex,
-  p7zip,
+  _7zz,
   rsync,
   nix-update-script,
   fetchpatch2,
@@ -20,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
     autoreconfHook
     flex
     bison
-    p7zip
+    _7zz
     rsync
   ];
 
@@ -48,8 +48,9 @@ stdenv.mkDerivation (finalAttrs: {
       chmod -R a+w linux-${kernel.version}
     else
       # ply wants to install header files to its build directory
-      # use 7z to handle multiple archive formats transparently
-      7z x ${kernel.src} -so | 7z x -aoa -si -ttar
+      # use 7zz to handle multiple archive formats transparently
+      # ! allow "Dangerous symbolic link path"s with `-snld` !
+      7zz x ${kernel.src} -so | 7zz x -snld -aoa -si -ttar
     fi
 
     configureFlagsArray+=(--with-kerneldir=$(echo $(pwd)/linux-*))
