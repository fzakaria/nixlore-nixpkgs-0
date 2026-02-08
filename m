From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] monkeys-audio: rename from monkeysAudio
Date: Sun, 08 Feb 2026 21:03:28 +0000
Message-ID: <488473.patch.212bbf4528a3@nixpkgs.nixlore.dev>
In-Reply-To: <488473@nixpkgs.nixlore.dev>
References: <488473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488473/commits/212bbf4528a3bc5af7f760a6c8b41488ba825b95
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fit attrname to pname
---
 pkgs/by-name/as/asunder/package.nix       |  4 +--
 pkgs/by-name/fl/flacon/package.nix        |  4 +--
 pkgs/by-name/mo/monkeys-audio/package.nix | 34 +++++++++++++++++++++++
 pkgs/by-name/mo/monkeysAudio/package.nix  | 34 -----------------------
 pkgs/by-name/sl/slimserver/package.nix    |  4 +--
 pkgs/top-level/aliases.nix                |  1 +
 6 files changed, 41 insertions(+), 40 deletions(-)
 create mode 100644 pkgs/by-name/mo/monkeys-audio/package.nix
 delete mode 100644 pkgs/by-name/mo/monkeysAudio/package.nix

diff --git a/pkgs/by-name/as/asunder/package.nix b/pkgs/by-name/as/asunder/package.nix
index 40c6d1009dd7..190df9934acc 100644
--- a/pkgs/by-name/as/asunder/package.nix
+++ b/pkgs/by-name/as/asunder/package.nix
@@ -20,7 +20,7 @@
   wavpack,
   #, musepackSupport ? false, TODO: mpcenc
   monkeysAudioSupport ? false,
-  monkeysAudio,
+  monkeys-audio,
   #, aacSupport ? false, TODO: neroAacEnc
 }:
 
@@ -31,7 +31,7 @@ let
     ++ lib.optional flacSupport flac
     ++ lib.optional opusSupport opusTools
     ++ lib.optional wavpackSupport wavpack
-    ++ lib.optional monkeysAudioSupport monkeysAudio
+    ++ lib.optional monkeysAudioSupport monkeys-audio
     ++ [ cdparanoia ];
 in
 
diff --git a/pkgs/by-name/fl/flacon/package.nix b/pkgs/by-name/fl/flacon/package.nix
index c592c8432c9d..594f25869473 100644
--- a/pkgs/by-name/fl/flacon/package.nix
+++ b/pkgs/by-name/fl/flacon/package.nix
@@ -14,7 +14,7 @@
   taglib,
   wavpack,
   vorbisgain,
-  monkeysAudio,
+  monkeys-audio,
   sox,
   gtk3,
   libsForQt5,
@@ -51,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
     mp3gain
     lame
     wavpack
-    monkeysAudio
+    monkeys-audio
     vorbisgain
     sox
   ];
diff --git a/pkgs/by-name/mo/monkeys-audio/package.nix b/pkgs/by-name/mo/monkeys-audio/package.nix
new file mode 100644
index 000000000000..6b88b7914e26
--- /dev/null
+++ b/pkgs/by-name/mo/monkeys-audio/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  stdenv,
+  fetchzip,
+  cmake,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  version = "12.09";
+  pname = "monkeys-audio";
+
+  src = fetchzip {
+    url = "https://monkeysaudio.com/files/MAC_${builtins.concatStringsSep "" (lib.strings.splitString "." finalAttrs.version)}_SDK.zip";
+    hash = "sha256-ACygfj+VV3cUvrnoU4cjvMFsTWnKOpzzfj+oMJbF5+I=";
+    stripRoot = false;
+  };
+
+  env.NIX_CFLAGS_COMPILE = toString [
+    # Otherwise, >> related build errors are encountered
+    "-std=c++11"
+  ];
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  meta = {
+    description = "APE codec and decompressor";
+    platforms = lib.platforms.linux;
+    mainProgram = "mac";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ doronbehar ];
+  };
+})
diff --git a/pkgs/by-name/mo/monkeysAudio/package.nix b/pkgs/by-name/mo/monkeysAudio/package.nix
deleted file mode 100644
index 6b88b7914e26..000000000000
--- a/pkgs/by-name/mo/monkeysAudio/package.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchzip,
-  cmake,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  version = "12.09";
-  pname = "monkeys-audio";
-
-  src = fetchzip {
-    url = "https://monkeysaudio.com/files/MAC_${builtins.concatStringsSep "" (lib.strings.splitString "." finalAttrs.version)}_SDK.zip";
-    hash = "sha256-ACygfj+VV3cUvrnoU4cjvMFsTWnKOpzzfj+oMJbF5+I=";
-    stripRoot = false;
-  };
-
-  env.NIX_CFLAGS_COMPILE = toString [
-    # Otherwise, >> related build errors are encountered
-    "-std=c++11"
-  ];
-
-  nativeBuildInputs = [
-    cmake
-  ];
-
-  meta = {
-    description = "APE codec and decompressor";
-    platforms = lib.platforms.linux;
-    mainProgram = "mac";
-    license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ doronbehar ];
-  };
-})
diff --git a/pkgs/by-name/sl/slimserver/package.nix b/pkgs/by-name/sl/slimserver/package.nix
index 6eecc81e51bd..59e2a1707901 100644
--- a/pkgs/by-name/sl/slimserver/package.nix
+++ b/pkgs/by-name/sl/slimserver/package.nix
@@ -5,7 +5,7 @@
   lame,
   lib,
   makeWrapper,
-  monkeysAudio,
+  monkeys-audio,
   nixosTests,
   perlPackages,
   sox,
@@ -24,7 +24,7 @@ let
       sox
       wavpack
     ]
-    ++ (lib.optional stdenv.hostPlatform.isLinux monkeysAudio)
+    ++ (lib.optional stdenv.hostPlatform.isLinux monkeys-audio)
   );
 
   libPath = lib.makeLibraryPath [
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 45239bd1f633..4780efaaea9b 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1266,6 +1266,7 @@ mapAliases {
   mold-wrapped = warnAlias "'mold-wrapped' has been renamed to 'mold'" pkgs.mold; # Added 2025-11-12
   mongodb-6_0 = throw "mongodb-6_0 has been removed, it's end of life since July 2025"; # Added 2025-07-23
   monitor = pantheon.elementary-monitor; # Added 2025-10-10
+  monkeysAudio = monkeys-audio; # Added 2026-02-08
   mono4 = mono6; # Added 2025-08-25
   mono5 = mono6; # Added 2025-08-25
   mono-addins = throw "mono-addins has been removed due to its dependency on the removed mono4. Consider alternative frameworks or migrate to newer .NET technologies."; # Added 2025-08-25
