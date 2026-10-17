From: "Dmitry Bogatov" <kaction.cc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgsStatic.rshim-user-space: fix build
Date: Sat, 17 Oct 2026 19:30:11 +0000
Message-ID: <575373.patch.9f45413d781d@nixpkgs.nixlore.dev>
In-Reply-To: <575373@nixpkgs.nixlore.dev>
References: <575373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575373/commits/9f45413d781d08ff04a03112aa2bc582657bdb42
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rs/rshim-user-space/package.nix | 42 ++++++++++++--------
 1 file changed, 26 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/rs/rshim-user-space/package.nix b/pkgs/by-name/rs/rshim-user-space/package.nix
index 4557b63d2197..590e37591099 100644
--- a/pkgs/by-name/rs/rshim-user-space/package.nix
+++ b/pkgs/by-name/rs/rshim-user-space/package.nix
@@ -4,6 +4,7 @@
   bashNonInteractive,
   coreutils,
   fetchFromGitHub,
+  fetchpatch,
   fuse3,
   gawk,
   gnugrep,
@@ -17,6 +18,7 @@
   procps,
   pv,
   stdenv,
+  systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemd,
   systemd,
   util-linux,
   which,
@@ -45,8 +47,8 @@ stdenv.mkDerivation (finalAttrs: {
     fuse3
     libusb1
     pciutils
-    systemd
-  ];
+  ]
+  ++ lib.optionals systemdSupport [ systemd ];
 
   patches = [
     # https://github.com/Mellanox/rshim-user-space/pull/391
@@ -56,6 +58,12 @@ stdenv.mkDerivation (finalAttrs: {
     # https://github.com/Mellanox/rshim-user-space/pull/363
     # Fix console handling under glibc >= 2.42 where struct termio was removed.
     ./fix-console-handling.patch
+
+    # https://github.com/Mellanox/rshim-user-space/pull/451
+    (fetchpatch {
+      url = "https://github.com/Mellanox/rshim-user-space/commit/03dfebef1bc026340bd9cb57220c8b4df9585af1.patch";
+      hash = "sha256-7qTEjJD1ZG7xIQRsmcBU3y1j7NlKyCRsEvFlsj7H5b8=";
+    })
   ];
 
   prePatch = ''
@@ -81,20 +89,22 @@ stdenv.mkDerivation (finalAttrs: {
   postFixup = lib.optionalString withBfbInstall ''
     wrapProgram $out/bin/bfb-install \
       --set PATH ${
-        lib.makeBinPath [
-          bashNonInteractive
-          coreutils
-          gawk
-          gnugrep
-          gnused
-          pciutils
-          perl
-          procps
-          pv
-          systemd
-          util-linux
-          which
-        ]
+        lib.makeBinPath (
+          [
+            bashNonInteractive
+            coreutils
+            gawk
+            gnugrep
+            gnused
+            pciutils
+            perl
+            procps
+            pv
+            util-linux
+            which
+          ]
+          ++ lib.optionals systemdSupport [ systemd ]
+        )
       }
   '';
 
