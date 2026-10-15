From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] stdenvBootstrapTools: revert patchelf version temporarily
Date: Thu, 15 Oct 2026 06:14:39 +0000
Message-ID: <574271.patch.35f027ae4535@nixpkgs.nixlore.dev>
In-Reply-To: <574271@nixpkgs.nixlore.dev>
References: <574271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574271/commits/35f027ae453592921f9da415e87742c3ba45bcc5
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/348845364/step/73/log
The comment and commit message are vcunat's.
---
 pkgs/stdenv/linux/make-bootstrap-tools.nix | 29 ++++++++++++++--------
 1 file changed, 19 insertions(+), 10 deletions(-)

diff --git a/pkgs/stdenv/linux/make-bootstrap-tools.nix b/pkgs/stdenv/linux/make-bootstrap-tools.nix
index 6a1507df734d..4f5a07b96b73 100644
--- a/pkgs/stdenv/linux/make-bootstrap-tools.nix
+++ b/pkgs/stdenv/linux/make-bootstrap-tools.nix
@@ -10,16 +10,25 @@ let
     libc
     ;
 
-  patchelf = pkgs.patchelf.overrideAttrs (previousAttrs: {
-    NIX_CFLAGS_COMPILE = (previousAttrs.NIX_CFLAGS_COMPILE or [ ]) ++ [
-      "-static-libgcc"
-      "-static-libstdc++"
-    ];
-    NIX_CFLAGS_LINK = (previousAttrs.NIX_CFLAGS_LINK or [ ]) ++ [
-      "-static-libgcc"
-      "-static-libstdc++"
-    ];
-  });
+  patchelf = pkgs.patchelf.overrideAttrs (
+    finalAttrs: previousAttrs: {
+      #FIXME: avoid version override after resolving https://github.com/NixOS/patchelf/pull/672
+      version = "0.15.2";
+      src = pkgs.fetchurl {
+        url = "https://github.com/NixOS/patchelf/releases/download/${finalAttrs.version}/patchelf-${finalAttrs.version}.tar.bz2";
+        hash = "sha256-F3RfVkFZyOIo/EEtplogSLhGxLa0Igt3y/IkFuAvLXw=";
+      };
+
+      NIX_CFLAGS_COMPILE = (previousAttrs.NIX_CFLAGS_COMPILE or [ ]) ++ [
+        "-static-libgcc"
+        "-static-libstdc++"
+      ];
+      NIX_CFLAGS_LINK = (previousAttrs.NIX_CFLAGS_LINK or [ ]) ++ [
+        "-static-libgcc"
+        "-static-libstdc++"
+      ];
+    }
+  );
 in
 rec {
   coreutilsMinimal = pkgs.coreutils.override (args: {
