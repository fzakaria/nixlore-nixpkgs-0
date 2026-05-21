From: "Adam Scott" <ascott.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] angle: fix pkgsStatic.angle
Date: Thu, 21 May 2026 14:51:44 +0000
Message-ID: <522685.patch.01f80aebbd1f@nixpkgs.nixlore.dev>
In-Reply-To: <522685@nixpkgs.nixlore.dev>
References: <522685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522685/commits/01f80aebbd1f59b03879cdbf6a982e7a7efb40dd
X-GitHub-Login: adamscott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/angle/package.nix | 94 +++++++++++++++++--------------
 1 file changed, 51 insertions(+), 43 deletions(-)

diff --git a/pkgs/by-name/an/angle/package.nix b/pkgs/by-name/an/angle/package.nix
index a7920e4b0e94..b49f812cdc89 100644
--- a/pkgs/by-name/an/angle/package.nix
+++ b/pkgs/by-name/an/angle/package.nix
@@ -131,49 +131,57 @@ stdenv.mkDerivation (finalAttrs: {
     patchShebangs build/toolchain/apple
   '';
 
-  installPhase = ''
-    runHook preInstall
-
-    install -v -m755 -D \
-      *${stdenv.hostPlatform.extensions.sharedLibrary}* \
-      -t "$out/lib"
-    install -v -m755 -D \
-      angle_shader_translator \
-      gaussian_distribution_gentables \
-      -t "$out/bin"
-
-    cp -rv ../../include "$out"
-
-    mkdir -p $out/lib/pkgconfig
-
-    cat > $out/lib/pkgconfig/angle.pc <<EOF
-    prefix=${placeholder "out"}
-    exec_prefix=''${prefix}
-    libdir=''${prefix}/lib
-    includedir=''${prefix}/include
-
-    Name: angle
-    Description: ${finalAttrs.meta.description}
-
-    URL: ${finalAttrs.meta.homepage}
-    Version: ${lib.versions.major finalAttrs.version}
-    Libs: -L''${libdir} -l${
-      lib.concatStringsSep " -l" [
-        "EGL"
-        "EGL_vulkan_secondaries"
-        "GLESv1_CM"
-        "GLESv2"
-        "GLESv2_vulkan_secondaries"
-        "GLESv2_with_capture"
-        "VkICD_mock_icd"
-        "feature_support"
-      ]
-    }
-    Cflags: -I''${includedir}
-    EOF
-
-    runHook postInstall
-  '';
+  installPhase =
+    let
+      hostPlatformLibraryExtension =
+        if stdenv.hostPlatform.isStatic then
+          stdenv.hostPlatform.extensions.staticLibrary
+        else
+          stdenv.hostPlatform.extensions.sharedLibrary;
+    in
+    ''
+      runHook preInstall
+
+      install -v -m755 -D \
+        *${hostPlatformLibraryExtension}* \
+        -t "$out/lib"
+      install -v -m755 -D \
+        angle_shader_translator \
+        gaussian_distribution_gentables \
+        -t "$out/bin"
+
+      cp -rv ../../include "$out"
+
+      mkdir -p $out/lib/pkgconfig
+
+      cat > $out/lib/pkgconfig/angle.pc <<EOF
+      prefix=${placeholder "out"}
+      exec_prefix=''${prefix}
+      libdir=''${prefix}/lib
+      includedir=''${prefix}/include
+
+      Name: angle
+      Description: ${finalAttrs.meta.description}
+
+      URL: ${finalAttrs.meta.homepage}
+      Version: ${lib.versions.major finalAttrs.version}
+      Libs: -L''${libdir} -l${
+        lib.concatStringsSep " -l" [
+          "EGL"
+          "EGL_vulkan_secondaries"
+          "GLESv1_CM"
+          "GLESv2"
+          "GLESv2_vulkan_secondaries"
+          "GLESv2_with_capture"
+          "VkICD_mock_icd"
+          "feature_support"
+        ]
+      }
+      Cflags: -I''${includedir}
+      EOF
+
+      runHook postInstall
+    '';
 
   meta = {
     description = "Conformant OpenGL ES implementation for Windows, Mac, Linux, iOS and Android";
