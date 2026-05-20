From: "Adam Scott" <ascott.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] angle: fix issue with string interpolation of pkg-config file
Date: Wed, 20 May 2026 21:12:29 +0000
Message-ID: <522385.patch.7c40a7c7091a@nixpkgs.nixlore.dev>
In-Reply-To: <522385@nixpkgs.nixlore.dev>
References: <522385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522385/commits/7c40a7c7091a9e93ec3b4f53769dd0ab49803480
X-GitHub-Login: adamscott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/angle/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/an/angle/package.nix b/pkgs/by-name/an/angle/package.nix
index a7920e4b0e94..a9da18c0deb4 100644
--- a/pkgs/by-name/an/angle/package.nix
+++ b/pkgs/by-name/an/angle/package.nix
@@ -146,18 +146,18 @@ stdenv.mkDerivation (finalAttrs: {
 
     mkdir -p $out/lib/pkgconfig
 
-    cat > $out/lib/pkgconfig/angle.pc <<EOF
-    prefix=${placeholder "out"}
-    exec_prefix=''${prefix}
-    libdir=''${prefix}/lib
-    includedir=''${prefix}/include
+    cat <<EOF > $out/lib/pkgconfig/angle.pc
+    prefix=$out
+    exec_prefix=$out
+    libdir=$out/lib
+    includedir=$out/include
 
     Name: angle
     Description: ${finalAttrs.meta.description}
 
     URL: ${finalAttrs.meta.homepage}
     Version: ${lib.versions.major finalAttrs.version}
-    Libs: -L''${libdir} -l${
+    Libs: -L$out/lib -l${
       lib.concatStringsSep " -l" [
         "EGL"
         "EGL_vulkan_secondaries"
@@ -169,7 +169,7 @@ stdenv.mkDerivation (finalAttrs: {
         "feature_support"
       ]
     }
-    Cflags: -I''${includedir}
+    Cflags: -I$out/include
     EOF
 
     runHook postInstall
