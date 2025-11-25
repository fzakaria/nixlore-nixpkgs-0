From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/24] added last required runtime dependency
Date: Tue, 25 Nov 2025 18:49:01 +0000
Message-ID: <465019.patch.34b889220d7f@nixpkgs.nixlore.dev>
In-Reply-To: <465019@nixpkgs.nixlore.dev>
References: <465019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465019/commits/34b889220d7f71721803fcce06101e1fdd784988
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../media_kit_libs_linux_donutware/default.nix                  | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/compilers/dart/package-source-builders/media_kit_libs_linux_donutware/default.nix b/pkgs/development/compilers/dart/package-source-builders/media_kit_libs_linux_donutware/default.nix
index 1b0aaeb23ce8..82bdf7816d97 100644
--- a/pkgs/development/compilers/dart/package-source-builders/media_kit_libs_linux_donutware/default.nix
+++ b/pkgs/development/compilers/dart/package-source-builders/media_kit_libs_linux_donutware/default.nix
@@ -7,6 +7,7 @@
   libGL,
   libx11,
   libgbm,
+  libdrm,
 }:
 
 { version, src, ... }:
@@ -28,6 +29,7 @@ stdenv.mkDerivation {
       runtimeDependencies+=('${lib.getLib libGL}')
       runtimeDependencies+=('${lib.getLib libx11}')
       runtimeDependencies+=('${lib.getLib libgbm}')
+      runtimeDependencies+=('${lib.getLib libdrm}')
     }
     preFixupHooks+=(mediaKitLibsLinuxFixupHook)
   '';
