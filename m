From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pulsar: 1.132.1 -> 1.133.0
Date: Fri, 30 Oct 2026 20:07:41 +0000
Message-ID: <581114.patch.5a59307646f2@nixpkgs.nixlore.dev>
In-Reply-To: <581114@nixpkgs.nixlore.dev>
References: <581114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581114/commits/5a59307646f23a9e602938466de11ee1bc789481
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/pulsar-edit/pulsar/blob/v1.133.0/CHANGELOG.md

Blog: https://blog.pulsar-edit.dev/posts/20261029-savetheclocktower-v1.133.0/#pulsar-v1.133.0%3A-el-ni%C3%B1o-edition
---
 pkgs/by-name/pu/pulsar/package.nix | 45 ++++++++++++++++++++++--------
 1 file changed, 34 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/pu/pulsar/package.nix b/pkgs/by-name/pu/pulsar/package.nix
index 3c890139c87e..085ae2991478 100644
--- a/pkgs/by-name/pu/pulsar/package.nix
+++ b/pkgs/by-name/pu/pulsar/package.nix
@@ -35,6 +35,7 @@
   libsecret,
   libxkbcommon,
   pango,
+  patchelf,
   systemdLibs,
   hunspellDicts,
   useHunspell ? true,
@@ -78,18 +79,38 @@ let
     systemdLibs
   ];
 
+  #FIXME: avoid pulling explicit patchelf after resolving https://github.com/NixOS/patchelf/pull/672
+  patchelf' = (
+    patchelf.overrideAttrs (
+      finalAttrs: previousAttrs: {
+        version = "0.15.2";
+        src = fetchurl {
+          url = "https://github.com/NixOS/patchelf/releases/download/${finalAttrs.version}/patchelf-${finalAttrs.version}.tar.bz2";
+          hash = "sha256-F3RfVkFZyOIo/EEtplogSLhGxLa0Igt3y/IkFuAvLXw=";
+        };
+      }
+    )
+  );
+
   # Hunspell
   hunspellDirs = map (lang: "${hunspellDicts.${lang}}/share/hunspell") languages;
-  hunspellTargetDirs = "$out/opt/Pulsar/resources/app.asar.unpacked/node_modules/spellchecker/vendor/hunspell_dictionaries";
-  hunspellCopyCommands = lib.concatMapStringsSep "\n" (
-    lang: "cp -r ${lang}/* ${hunspellTargetDirs};"
-  ) hunspellDirs;
+  hunspellTargetDirs = "$out/opt/Pulsar/resources/app.asar.unpacked/node_modules/@pulsar-edit/spellchecker";
+  hunspellCopyCommands = ''
+    if [[ ! -d ${hunspellTargetDirs} ]]; then
+      echo >&2 'ERROR: ''${hunspellTargetDirs} not found!'
+      false
+    fi
+    mkdir -p ${hunspellTargetDirs}/vendor/hunspell_dictionaries
+    ${lib.concatMapStringsSep "\n" (
+      lang: "cp -r ${lang}/* ${hunspellTargetDirs}/vendor/hunspell_dictionaries;"
+    ) hunspellDirs}
+  '';
 
 in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pulsar";
-  version = "1.132.1";
+  version = "1.133.0";
 
   src =
     finalAttrs.passthru.srcs.${stdenv.hostPlatform.system}
@@ -98,11 +119,11 @@ stdenv.mkDerivation (finalAttrs: {
   passthru.srcs = {
     x86_64-linux = fetchurl {
       url = "https://github.com/pulsar-edit/pulsar/releases/download/v${finalAttrs.version}/Linux.pulsar-${finalAttrs.version}.tar.gz";
-      hash = "sha256-66kubyDMEHgRdT38TTESMIZ+wQPPXWHBc0jYY3aMSkU=";
+      hash = "sha256-8FBt+sR6LO9TrP07jViGHlFL0P2JczHEhMRxKOFfBZA=";
     };
     aarch64-linux = fetchurl {
       url = "https://github.com/pulsar-edit/pulsar/releases/download/v${finalAttrs.version}/ARM.Linux.pulsar-${finalAttrs.version}-arm64.tar.gz";
-      hash = "sha256-MTWqUlbfjJlIQVy0YBLbenMzA7Xgnkr34nr2t8nhofc=";
+      hash = "sha256-mvgHu3RVBc1QFNViTOalZkTQFkURzxbYmSM0i9M27Ss=";
     };
   };
 
@@ -120,6 +141,7 @@ stdenv.mkDerivation (finalAttrs: {
     wrapGAppsHook3
     copyDesktopItems
     asar
+    patchelf'
   ];
 
   buildInputs = [
@@ -212,14 +234,13 @@ stdenv.mkDerivation (finalAttrs: {
   + ''
     # Patch the bundled node executables
     find $opt -name "*.node" -exec patchelf --set-rpath "${newLibpath}:$opt" {} \;
-    # Also patch the node executable for apm
+    # Also patch the node executable for ppm
     patchelf --set-rpath "${newLibpath}:$opt" $opt/resources/app/ppm/bin/node
 
     # The pre-packaged ASAR bundle comes with prebuild binaries, expecting libstdc++.so.6
     asarBundle=$TMPDIR/asarbundle
     asar e $opt/resources/app.asar $asarBundle
     find $asarBundle -name "*.node" -exec patchelf --set-rpath "${newLibpath}:$opt" --add-needed libstdc++.so.6 {} \;
-    unlink $asarBundle/node_modules/document-register-element/dre # Self referencing symlink, breaking asar rebundling
     asar p $asarBundle $opt/resources/app.asar
     rm -rf $asarBundle
 
@@ -291,7 +312,9 @@ stdenv.mkDerivation (finalAttrs: {
       pbsds
     ];
     # https://www.electronjs.org/docs/latest/tutorial/electron-timelines
-    # a bump is expected (pulsar v1.131.0 bumped electron 12.2.3 -> 30.0.9 in february 2026)
-    knownVulnerabilities = [ "Electron version 30 is EOL" ];
+    # more electron bumps are expected:
+    # - pulsar v1.131.0 bumped electron 12.2.3 -> 30.0.9 in february 2026
+    # - pulsar v1.133.0 bumped electron 30.0.9 -> 32.3.3 in october 2026
+    knownVulnerabilities = [ "Electron version 32 is EOL" ];
   };
 })
