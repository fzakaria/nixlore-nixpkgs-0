From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wildmidi: enable strictDeps, structuredAttrs, clean up, modernize
Date: Sat, 05 Dec 2026 11:09:55 +0000
Message-ID: <597890.patch.7aa2c5869c94@nixpkgs.nixlore.dev>
In-Reply-To: <597890@nixpkgs.nixlore.dev>
References: <597890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597890/commits/7aa2c5869c942f338ecb36bf557fd574c865beee
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream .pc.in file was fixed in https://github.com/Mindwerks/wildmidi/commit/c4a6330272174b80afac227f52699128afa02372
so we don't need the substitutions anymore.

Missing libm also doesn't seem to be a problem anymore.
---
 pkgs/by-name/wi/wildmidi/package.nix | 30 ++++++++++++++++++----------
 1 file changed, 19 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/wi/wildmidi/package.nix b/pkgs/by-name/wi/wildmidi/package.nix
index ce30cdbb8dfa..d9f52fde0ed3 100644
--- a/pkgs/by-name/wi/wildmidi/package.nix
+++ b/pkgs/by-name/wi/wildmidi/package.nix
@@ -6,35 +6,30 @@
   cmake,
   alsa-lib,
   freepats,
+  testers,
 }:
 
 let
   defaultCfgPath = "${placeholder "out"}/etc/wildmidi/wildmidi.cfg";
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "wildmidi";
   version = "0.5.0";
 
   src = fetchFromGitHub {
     owner = "Mindwerks";
     repo = "wildmidi";
-    rev = "${pname}-${version}";
-    sha256 = "sha256-KFJW2m7TJ0RExK/C0XHyOefKGFLUszl7Jh6l10NjeHM=";
+    tag = "wildmidi-${finalAttrs.version}";
+    hash = "sha256-KFJW2m7TJ0RExK/C0XHyOefKGFLUszl7Jh6l10NjeHM=";
   };
 
   nativeBuildInputs = [ cmake ];
 
   buildInputs = lib.optionals stdenv.buildPlatform.isLinux [
     alsa-lib
-    stdenv.cc.libc # couldn't find libm
   ];
 
-  preConfigure = ''
-    # https://github.com/Mindwerks/wildmidi/issues/236
-    substituteInPlace src/wildmidi.pc.in \
-      --replace '$'{exec_prefix}/@CMAKE_INSTALL_LIBDIR@ @CMAKE_INSTALL_FULL_LIBDIR@ \
-      --replace '$'{exec_prefix}/@CMAKE_INSTALL_INCLUDEDIR@ @CMAKE_INSTALL_FULL_INCLUDEDIR@
-  '';
+  strictDeps = true;
 
   cmakeFlags = [
     "-DWILDMIDI_CFG=${defaultCfgPath}"
@@ -55,6 +50,17 @@ stdenv.mkDerivation rec {
       ln -s ${defaultCfg} ${defaultCfgPath}
     '';
 
+  passthru.tests = {
+    pkg-config = testers.hasPkgConfigModules {
+      package = finalAttrs.finalPackage;
+    };
+    cmake-config = testers.hasCmakeConfigModules {
+      package = finalAttrs.finalPackage;
+    };
+  };
+
+  __structuredAttrs = true;
+
   meta = {
     description = "Software MIDI player and library";
     mainProgram = "wildmidi";
@@ -67,5 +73,7 @@ stdenv.mkDerivation rec {
     license = lib.licenses.lgpl3;
     platforms = lib.platforms.unix;
     maintainers = [ lib.maintainers.bjornfor ];
+    pkgConfigModules = [ "wildmidi" ];
+    cmakeConfigModules = [ "WildMidi" ];
   };
-}
+})
