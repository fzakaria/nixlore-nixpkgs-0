From: "Cheng Shao" <terrorjack@type.dance>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crun: enable libkrun support when applicable
Date: Sun, 29 Mar 2026 09:20:35 +0000
Message-ID: <504644.patch.e4937ed7c2bc@nixpkgs.nixlore.dev>
In-Reply-To: <504644@nixpkgs.nixlore.dev>
References: <504644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504644/commits/e4937ed7c2bc6bf0aecf125cb214cf403d2c3c39
X-GitHub-Login: TerrorJack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch makes `crun` build with `libkrun` support when applicable,
so that `podman` can be used with `--runtime krun` to run containers
as `libkrun`-managed microvms out of the box.
---
 pkgs/by-name/cr/crun/package.nix | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/pkgs/by-name/cr/crun/package.nix b/pkgs/by-name/cr/crun/package.nix
index fa878d0e9395..e6106da772a2 100644
--- a/pkgs/by-name/cr/crun/package.nix
+++ b/pkgs/by-name/cr/crun/package.nix
@@ -6,6 +6,8 @@
   go-md2man,
   pkg-config,
   libcap,
+  libkrun,
+  libkrun-sev,
   libseccomp,
   python3,
   systemdMinimal,
@@ -13,6 +15,8 @@
   nixosTests,
   criu,
   versionCheckHook,
+  withLibkrun ? lib.meta.availableOn stdenv.hostPlatform libkrun,
+  withLibkrunSEV ? false,
 }:
 
 let
@@ -70,6 +74,16 @@ stdenv.mkDerivation (finalAttrs: {
     libseccomp
     systemdMinimal
     yajl
+  ]
+  ++ lib.optionals withLibkrun [
+    libkrun
+  ]
+  ++ lib.optionals withLibkrunSEV [
+    libkrun-sev
+  ];
+
+  configureFlags = lib.optionals withLibkrun [
+    "--with-libkrun"
   ];
 
   enableParallelBuilding = true;
@@ -88,6 +102,14 @@ stdenv.mkDerivation (finalAttrs: {
     ${lib.concatMapStringsSep "\n" (
       e: "substituteInPlace Makefile.am --replace-fail 'tests/${e}' ''"
     ) disabledTests}
+  ''
+  + lib.optionalString withLibkrun ''
+    substituteInPlace src/libcrun/handlers/krun.c \
+      --replace-fail '"libkrun.so.1"' '"${libkrun}/lib/libkrun.so.1"'
+  ''
+  + lib.optionalString withLibkrunSEV ''
+    substituteInPlace src/libcrun/handlers/krun.c \
+      --replace-fail '"libkrun-sev.so.1"' '"${libkrun-sev}/lib/libkrun-sev.so.1"'
   '';
 
   doCheck = true;
