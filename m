From: "mkorje" <max@mkor.je>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vvenc: fix pkg-config paths
Date: Wed, 15 Jul 2026 11:45:00 +0000
Message-ID: <542209.patch.e047165213f0@nixpkgs.nixlore.dev>
In-Reply-To: <542209@nixpkgs.nixlore.dev>
References: <542209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542209/commits/e047165213f0897f6dd3596bd31af7fe18642016
X-GitHub-Login: mkorje
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vv/vvenc/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/vv/vvenc/package.nix b/pkgs/by-name/vv/vvenc/package.nix
index 25d08a97f4f2..26bfc35248a0 100644
--- a/pkgs/by-name/vv/vvenc/package.nix
+++ b/pkgs/by-name/vv/vvenc/package.nix
@@ -44,6 +44,16 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
   ];
 
+  postPatch = ''
+    substituteInPlace pkgconfig/libvvenc.pc.in \
+      --replace-fail \
+        'libdir=@CMAKE_INSTALL_PREFIX@/@CMAKE_INSTALL_LIBDIR@' \
+        'libdir=@CMAKE_INSTALL_FULL_LIBDIR@' \
+      --replace-fail \
+        'includedir=@CMAKE_INSTALL_PREFIX@/@CMAKE_INSTALL_INCLUDEDIR@' \
+        'includedir=@CMAKE_INSTALL_FULL_INCLUDEDIR@'
+  '';
+
   doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
 
   passthru = {
