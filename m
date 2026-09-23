From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] various: fix formatting
Date: Wed, 23 Sep 2026 21:36:13 +0000
Message-ID: <566326.patch.53bc4d6aa3a6@nixpkgs.nixlore.dev>
In-Reply-To: <566326@nixpkgs.nixlore.dev>
References: <566326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566326/commits/53bc4d6aa3a65bd08347344fa05c4d680a9d3088
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/facter/camera/ipu6.nix        | 2 +-
 nixos/modules/services/x11/desktop-managers/xfce.nix | 6 +++---
 nixos/tests/moduleStateRevisions.nix                 | 2 +-
 pkgs/build-support/dart/pub2nix/pubspec-lock.nix     | 2 +-
 pkgs/by-name/in/iniparser/package.nix                | 6 +++---
 pkgs/os-specific/bsd/freebsd/pkgs/filterSource.nix   | 6 +++---
 6 files changed, 12 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/hardware/facter/camera/ipu6.nix b/nixos/modules/hardware/facter/camera/ipu6.nix
index 5319d8bf3d49..799c22188824 100644
--- a/nixos/modules/hardware/facter/camera/ipu6.nix
+++ b/nixos/modules/hardware/facter/camera/ipu6.nix
@@ -66,7 +66,7 @@ let
       in
       bus_type.name == "PCI"
       && devices
-      ? "${vendorHex}:${deviceHex}:${subVendorHex}:${subDeviceHex}/${baseClassHex}-${subClassHex}-${revisionHex}"
+        ? "${vendorHex}:${deviceHex}:${subVendorHex}:${subDeviceHex}/${baseClassHex}-${subClassHex}-${revisionHex}"
     );
 in
 {
diff --git a/nixos/modules/services/x11/desktop-managers/xfce.nix b/nixos/modules/services/x11/desktop-managers/xfce.nix
index 332c78b3658a..d448f10cdfa8 100644
--- a/nixos/modules/services/x11/desktop-managers/xfce.nix
+++ b/nixos/modules/services/x11/desktop-managers/xfce.nix
@@ -209,9 +209,9 @@ in
           DesktopNames=XFCE
           Keywords=xfce;wayland;desktop;environment;session;
         '').overrideAttrs
-        (_: {
-          passthru.providedSessions = [ "xfce-wayland" ];
-        })
+          (_: {
+            passthru.providedSessions = [ "xfce-wayland" ];
+          })
       )
     ];
 
diff --git a/nixos/tests/moduleStateRevisions.nix b/nixos/tests/moduleStateRevisions.nix
index 3bce4c312488..9b2cc98dc715 100644
--- a/nixos/tests/moduleStateRevisions.nix
+++ b/nixos/tests/moduleStateRevisions.nix
@@ -15,7 +15,7 @@ let
   testModule =
     path:
     evalModuleStateRevisions (lib.setAttrByPath path { enable = true; })
-    ? "${builtins.concatStringsSep "." path}.stateRevision";
+      ? "${builtins.concatStringsSep "." path}.stateRevision";
 in
 assert evalModuleStateRevisions { } == { };
 assert testModule [
diff --git a/pkgs/build-support/dart/pub2nix/pubspec-lock.nix b/pkgs/build-support/dart/pub2nix/pubspec-lock.nix
index 73788f535a90..2a6973c90043 100644
--- a/pkgs/build-support/dart/pub2nix/pubspec-lock.nix
+++ b/pkgs/build-support/dart/pub2nix/pubspec-lock.nix
@@ -151,7 +151,7 @@ let
                 "sdk" = mkSdkDependencySource;
               }
               .${details.source}
-              name
+                name
             )
               details
           ))
diff --git a/pkgs/by-name/in/iniparser/package.nix b/pkgs/by-name/in/iniparser/package.nix
index 3d1a5af3a3f4..f02b029cee4e 100644
--- a/pkgs/by-name/in/iniparser/package.nix
+++ b/pkgs/by-name/in/iniparser/package.nix
@@ -54,9 +54,9 @@ stdenv.mkDerivation (finalAttrs: {
       (unity-test.override {
         supportDouble = true;
       }).overrideAttrs
-      {
-        doCheck = false;
-      }
+        {
+          doCheck = false;
+        }
     )
   ];
 
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/filterSource.nix b/pkgs/os-specific/bsd/freebsd/pkgs/filterSource.nix
index 80dad06be8f8..a5220d11a2fa 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/filterSource.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/filterSource.nix
@@ -28,9 +28,9 @@ runCommand "${pname}-filtered-src"
           enableOpenSSL = false;
           enableLZ4 = false;
         }).overrideAttrs
-        {
-          doCheck = false;
-        }
+          {
+            doCheck = false;
+          }
       )
     ];
   }
