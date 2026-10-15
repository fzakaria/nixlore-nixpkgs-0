From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gnat-bootstrap: revert patchelf version temporarily
Date: Thu, 15 Oct 2026 06:14:40 +0000
Message-ID: <574271.patch.6cd13711c3e5@nixpkgs.nixlore.dev>
In-Reply-To: <574271@nixpkgs.nixlore.dev>
References: <574271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574271/commits/6cd13711c3e572c983ea6f908d61810acd00f3d9
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/348675339/step/4/log/tail
---
 .../development/compilers/gnat-bootstrap/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/compilers/gnat-bootstrap/default.nix b/pkgs/development/compilers/gnat-bootstrap/default.nix
index 1a710e765b2e..f776ef6ef102 100644
--- a/pkgs/development/compilers/gnat-bootstrap/default.nix
+++ b/pkgs/development/compilers/gnat-bootstrap/default.nix
@@ -2,6 +2,8 @@
   stdenv,
   lib,
   autoPatchelfHook,
+  patchelf,
+  fetchurl,
   fetchzip,
   xz,
   ncurses5,
@@ -141,6 +143,16 @@ stdenv.mkDerivation (
       zlib
     ]
     ++ lib.optionals stdenv.buildPlatform.isLinux [
+      #FIXME: avoid pulling explicit patchelf after resolving https://github.com/NixOS/patchelf/pull/672
+      (patchelf.overrideAttrs (
+        finalAttrs: previousAttrs: {
+          version = "0.15.2";
+          src = fetchurl {
+            url = "https://github.com/NixOS/patchelf/releases/download/${finalAttrs.version}/patchelf-${finalAttrs.version}.tar.bz2";
+            hash = "sha256-F3RfVkFZyOIo/EEtplogSLhGxLa0Igt3y/IkFuAvLXw=";
+          };
+        }
+      ))
       autoPatchelfHook
       glibc
     ]
