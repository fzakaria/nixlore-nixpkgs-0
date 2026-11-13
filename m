From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mp4v2: 5.0.1 -> 2.1.3, switch to the mp4v2.org fork
Date: Fri, 13 Nov 2026 08:13:48 +0000
Message-ID: <587556.patch.29c190a92491@nixpkgs.nixlore.dev>
In-Reply-To: <587556@nixpkgs.nixlore.dev>
References: <587556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587556/commits/29c190a924913cfc1ad0563574e5330635f54abd
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mp4v2/package.nix | 87 +++++++++++++++++++++++++------
 1 file changed, 70 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/mp/mp4v2/package.nix b/pkgs/by-name/mp/mp4v2/package.nix
index 81d8b94381da..0818819a6d06 100644
--- a/pkgs/by-name/mp/mp4v2/package.nix
+++ b/pkgs/by-name/mp/mp4v2/package.nix
@@ -1,41 +1,94 @@
 {
-  stdenv,
-  lib,
+  autoreconfHook,
+  dejagnu,
   fetchFromGitHub,
+  fetchpatch2,
+  help2man,
+  lib,
+  nix-update-script,
+  pkg-config,
+  pkgConfigCheckHook,
+  stdenv,
+  versionCheckHook,
 }:
-
+let
+  inherit (lib.lists) optional;
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "mp4v2";
-  version = "5.0.1";
+  version = "2.1.3";
 
   src = fetchFromGitHub {
-    # 2020-06-20: THE current upstream, maintained and used in distros fork.
-    owner = "TechSmith";
+    owner = "enzo1982";
     repo = "mp4v2";
-    rev = "Release-ThirdParty-MP4v2-${finalAttrs.version}";
-    sha256 = "sha256-OP+oVTH9pqYfHtYL1Kjrs1qey/J40ijLi5Gu8GJnvSY=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-PzpfhufpOcnJhqbDw/pJb26dBlXb/Ojvdx7LicLHtZk=";
   };
 
-  env.NIX_CFLAGS_COMPILE = "-Wno-error=narrowing";
+  patches = [
+    (fetchpatch2 {
+      name = "CVE-2023-33716+CVE-2023-33720.patch";
+      url = "https://github.com/enzo1982/mp4v2/commit/0f97a87685c8fcf9d7b9b21167265b21b1c34cc5.patch?full_index=1";
+      hash = "sha256-n2yt+zmHsWOSVPwrCJY67yKATISSPULKehzxo7FFwWY=";
+    })
+    (fetchpatch2 {
+      name = "CVE-2023-33717+CVE-2023-33718+CVE-2023-33719.patch";
+      url = "https://github.com/enzo1982/mp4v2/commit/c724815a541b763455ff38922af96f652627bce6.patch?full_index=1";
+      hash = "sha256-8l+TAHUWvWTa9fe0Vfy8g/7X4JTpdvT711UAfaOzIyY=";
+    })
+  ];
+
+  outputs = [
+    "out"
+    "dev"
+    "lib"
+  ]
+  ++ optional (stdenv.buildPlatform.canExecute stdenv.hostPlatform) "man";
+
+  __structuredAttrs = true;
+  strictDeps = true;
 
-  # `faac' expects `mp4.h'.
-  postInstall = "ln -s mp4v2/mp4v2.h $out/include/mp4.h";
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ]
+  ++ optional (stdenv.buildPlatform.canExecute stdenv.hostPlatform) help2man;
+
+  makeFlags = optional (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) "man1_MANS=";
 
   enableParallelBuilding = true;
 
+  doCheck = true;
+  nativeCheckInputs = [ dejagnu ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [
+    pkgConfigCheckHook
+    versionCheckHook
+  ];
+  pkgConfigModules = [ "mp4v2" ];
+  versionCheckProgram = "${placeholder "out"}/bin/mp4file";
+
+  passthru.updateScript = nix-update-script { };
+
   meta = {
-    description = "Provides functions to read, create, and modify mp4 files";
+    inherit (finalAttrs) pkgConfigModules;
+    changelog = "https://github.com/enzo1982/mp4v2/releases/tag/${finalAttrs.src.tag}";
+    description = "Library and tools to read, create, and modify MP4 files";
     longDescription = ''
-      MP4v2 library provides an API to work with mp4 files
-      as defined by ISO-IEC:14496-1:2001 MPEG-4 Systems.
-      This container format is derived from Apple's QuickTime format.
+      The MP4v2 library provides an API to create and modify MP4 files as
+      defined by ISO-IEC:14496-1:2001 MPEG-4 Systems. This file format is
+      derived from Apple's QuickTime file format that has been used as a
+      multimedia file format in a variety of platforms and applications. It
+      is a very powerful and extensible format that can accommodate
+      practically any type of media.
     '';
-    homepage = "https://github.com/TechSmith/mp4v2";
+    homepage = "https://mp4v2.org";
+    license = lib.licenses.mpl11;
     maintainers = with lib.maintainers; [
       Anton-Latukha
       connor-grady
     ];
     platforms = lib.platforms.unix;
-    license = lib.licenses.mpl11;
   };
 })
