From: "Rasmus Enevoldsen" <rasmus@enev.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] festival: init at 2.5.0
Date: Sat, 27 Jun 2026 18:35:56 +0000
Message-ID: <536089.patch.9970fb53d0b4@nixpkgs.nixlore.dev>
In-Reply-To: <536089@nixpkgs.nixlore.dev>
References: <536089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536089/commits/9970fb53d0b4ebe291744b353b24c4769ba76a3a
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Includes
- base package with wrapper
- voice builder with test
- file to include voices

Assisted-by: Claude Sonnet 4.6 Low
---
 pkgs/by-name/fe/festival/package.nix          | 170 ++++++++++++++++++
 .../festival/voices/build-festival-voice.nix  |  73 ++++++++
 pkgs/by-name/fe/festival/voices/default.nix   |  16 ++
 pkgs/by-name/fe/festival/wrapper.nix          |  75 ++++++++
 pkgs/top-level/all-packages.nix               |   2 +
 5 files changed, 336 insertions(+)
 create mode 100644 pkgs/by-name/fe/festival/package.nix
 create mode 100644 pkgs/by-name/fe/festival/voices/build-festival-voice.nix
 create mode 100644 pkgs/by-name/fe/festival/voices/default.nix
 create mode 100644 pkgs/by-name/fe/festival/wrapper.nix

diff --git a/pkgs/by-name/fe/festival/package.nix b/pkgs/by-name/fe/festival/package.nix
new file mode 100644
index 000000000000..3c0b82b2aef1
--- /dev/null
+++ b/pkgs/by-name/fe/festival/package.nix
@@ -0,0 +1,170 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  fetchFromGitHub,
+  symlinkJoin,
+  callPackage,
+  festivalVoices,
+
+  # Toogles
+  withSpeechdSupport ? true,
+
+  # Dependencies
+  speech-tools,
+  ncurses,
+  alsa-lib,
+
+  # Tests
+  testers,
+}:
+# https://gitlab.archlinux.org/archlinux/packaging/packages/festival/-/blob/main/PKGBUILD?ref_type=heads
+stdenv.mkDerivation (finalAttrs: {
+  pname = "festival";
+  version = "2.5.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  srcs = [
+    (fetchurl {
+      url = "http://festvox.org/packed/${finalAttrs.pname}/${lib.versions.majorMinor finalAttrs.version}/${finalAttrs.pname}-${finalAttrs.version}-release.tar.gz";
+      hash = "sha256-TJAHQmsSUpBZnZMd9BDi3vUeaKiu69ibSmHHyWwJpLQ=";
+    })
+    (fetchurl {
+      url = "http://festvox.org/packed/${finalAttrs.pname}/${lib.versions.majorMinor finalAttrs.version}/festlex_CMU.tar.gz";
+      hash = "sha256-wZQwkZvKRdU2jNTIKvYVP7zJakh+vTC3i188CHGLfAc=";
+    })
+    (fetchurl {
+      url = "http://festvox.org/packed/${finalAttrs.pname}/${lib.versions.majorMinor finalAttrs.version}/festlex_OALD.tar.gz";
+      hash = "sha256-4zo0U5DUx2+LmHsGpTMrzdCxaM9nyV3cMnD5Fjy+Yfg=";
+    })
+    (fetchurl {
+      url = "http://festvox.org/packed/${finalAttrs.pname}/${lib.versions.majorMinor finalAttrs.version}/festlex_POSLEX.tar.gz";
+      hash = "sha256-58bjZC29Ww1klCvAFamG/dYkSnnlHsLoMJ5j1WnknqM=";
+    })
+  ];
+
+  freebsoftUtilsSrc = fetchFromGitHub {
+    owner = "brailcom";
+    repo = "festival-freebsoft-utils";
+    # current master, 2026-06-21
+    # it is a commit from February 11, 2013
+    rev = "a7ef791e640fc9ff63ccbc0ee18ff71b94ac5255";
+    hash = "sha256-C+JJfDuGEWN9VvlVUMkSknaJ8PJatsynPFZWpokZWCA=";
+  };
+
+  sourceRoot = "${finalAttrs.pname}";
+
+  buildInputs = [
+    speech-tools
+    ncurses
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    alsa-lib
+  ];
+
+  makeFlags = [
+    "CC=${stdenv.cc.targetPrefix}cc"
+    "CXX=${stdenv.cc.targetPrefix}c++"
+  ];
+
+  configureFlags = [
+    "--prefix=${placeholder "out"}"
+    "--libdir=${placeholder "out"}/lib"
+  ];
+
+  preConfigure = ''
+    # Important: patch the compiled-in default path
+     substituteInPlace config/project.mak \
+       --replace-fail 'FTLIBDIR = $(FESTIVAL_HOME)/lib' \
+                      'FTLIBDIR = ${placeholder "out"}/lib'
+
+    sed -e s@/usr/bin/@@g -i $( grep -rl '/usr/bin/' . )
+    sed -re 's@/bin/(rm|printf|uname)@\1@g' -i $( grep -rl '/bin/' . )
+
+    substituteInPlace configure \
+      --replace-fail 'main(){return(0);}' 'int main(){return(0);}'
+
+  '';
+
+  preBuild = ''
+    substituteInPlace config/config \
+      --replace-fail 'EST=$(TOP)/../speech_tools' 'EST=${
+        symlinkJoin {
+          name = "speech_tools-merged";
+          paths = [
+            speech-tools
+            speech-tools.dev
+          ];
+        }
+      }'
+  '';
+
+  postBuild = ''
+    # Compile the docs
+    (cd doc && make)
+  '';
+
+  # VCLocalRules is not a binary
+  # default_voices cannot be used in a sandbox
+  # text2wave is broken
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/man/man1
+    mv doc/festival.1 doc/festival_client.1 "$out/share/man/man1/"
+
+    mkdir -p "$out"/{bin,doc,lib}
+    for d in bin doc lib; do
+      for i in ./$d/*; do
+        test "$(basename "$i")" = "Makefile" ||
+        test "$i" = "./bin/VCLocalRules" ||
+        test "$i" = "./bin/default_voices" ||
+        test "$i" = "./bin/text2wave" ||
+          cp -r "$(readlink -f $i)" "$out/$d"
+      done
+    done
+
+    runHook postInstall
+  '';
+
+  postInstall = lib.optionalString withSpeechdSupport ''
+    cp ${finalAttrs.freebsoftUtilsSrc}/*.scm $out/lib/
+  '';
+
+  passthru = {
+    tests = {
+      version = testers.testVersion {
+        package = finalAttrs.finalPackage;
+      };
+      wrapper-all = finalAttrs.finalPackage.withVoices (v: builtins.attrValues v);
+    };
+
+    packages = festivalVoices;
+
+    withVoices =
+      voicesFn:
+      finalAttrs.passthru.withSiteInitConfig voicesFn {
+        defaultVoice = null;
+        extraSiteInit = "";
+      };
+
+    withSiteInitConfig = callPackage ./wrapper.nix {
+      festival = finalAttrs.finalPackage;
+      inherit withSpeechdSupport;
+    };
+  };
+
+  meta = {
+    description = "Festival is a multi-lingual speech synthesis from the CMU";
+    homepage = "http://festvox.org/festival/";
+    license = with lib.licenses; [
+      free # the license should be `festvox`
+      # freebsoft-utils's license
+      gpl2Only
+    ];
+    mainProgram = "festival";
+    maintainers = with lib.maintainers; [ WiredMic ];
+  };
+})
diff --git a/pkgs/by-name/fe/festival/voices/build-festival-voice.nix b/pkgs/by-name/fe/festival/voices/build-festival-voice.nix
new file mode 100644
index 000000000000..f6d69517d328
--- /dev/null
+++ b/pkgs/by-name/fe/festival/voices/build-festival-voice.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  stdenv,
+  runCommand,
+  festival,
+}:
+
+attrsOrFn:
+
+let
+  attrs = if lib.isFunction attrsOrFn then lib.fix attrsOrFn else attrsOrFn;
+  voiceName = attrs.passthru.voiceName;
+in
+
+stdenv.mkDerivation (
+  finalAttrs:
+  let
+    defaultPassthru = {
+      inherit voiceName;
+      tests.synthesizes =
+        runCommand "${finalAttrs.pname}-test"
+          {
+            nativeBuildInputs = [
+              (festival.withSiteInitConfig (_: [ finalAttrs.finalPackage ]) { defaultVoice = voiceName; })
+            ];
+          }
+          ''
+            # Test if the voice can produce sound
+            tmpfile=$(mktemp /tmp/XXXXXX.wav)
+            output=$(echo "(utt.save.wave \
+              (utt.synth (Utterance Text \"hello world\")) \
+              \"$tmpfile\")" | festival 2>&1) && festivalExit=0 || festivalExit=$?
+            if echo "$output" | grep -qE "SIOD ERROR|Cannot open|No such file|sh: "; then
+              echo "Error detected:"
+              echo "$output"
+              exit 1
+            fi
+            size=$(stat -c%s "$tmpfile")
+            test $size -gt 44 || (echo "No audio generated (only $size bytes)" && exit 1)
+
+            # Test if the voice shows in the voice.list
+            if ! echo "(print (voice.list))" | festival 2>&1 | grep -q "${voiceName}"; then
+              echo "Voice ${voiceName} not found in voice-locations"
+              exit 1
+            fi
+
+            mkdir $out
+          '';
+    };
+  in
+  {
+    dontBuild = true;
+    dontConfigure = true;
+    dontFixup = true;
+    __structuredAttrs = true;
+    strictDeps = true;
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p "$out"
+      cp -r lib "$out/lib"
+
+      runHook postInstall
+    '';
+
+    passthru = defaultPassthru // (attrs.passthru or { });
+
+    meta.platforms = lib.platforms.all;
+
+  }
+  // (removeAttrs attrs [ "passthru" ])
+)
diff --git a/pkgs/by-name/fe/festival/voices/default.nix b/pkgs/by-name/fe/festival/voices/default.nix
new file mode 100644
index 000000000000..74a2e1185d9c
--- /dev/null
+++ b/pkgs/by-name/fe/festival/voices/default.nix
@@ -0,0 +1,16 @@
+{
+  lib,
+  stdenv,
+  newScope,
+}:
+
+lib.makeScope newScope (self: {
+
+  buildFestivalVoice = self.callPackage ./build-festival-voice.nix {
+    inherit lib stdenv;
+  };
+
+  # All voices must have the same name as in festival
+  # echo '(mapcar (lambda (v) (format t "%s\n" v)) (voice.list))' | festival 2>/dev/null | grep -E '^[a-zA-Z0-9_]+$'
+
+})
diff --git a/pkgs/by-name/fe/festival/wrapper.nix b/pkgs/by-name/fe/festival/wrapper.nix
new file mode 100644
index 000000000000..4e63d75a4647
--- /dev/null
+++ b/pkgs/by-name/fe/festival/wrapper.nix
@@ -0,0 +1,75 @@
+{
+  lib,
+  symlinkJoin,
+  makeWrapper,
+  glibc,
+  sox,
+  festival,
+  withSpeechdSupport ? false,
+}:
+
+voicesFn:
+{
+  defaultVoice ? null,
+  extraSiteInit ? "",
+}:
+let
+  selectedVoices = voicesFn (lib.filterAttrs (_: lib.isDerivation) festival.passthru.packages);
+
+  extraBins = lib.unique (lib.concatMap (v: v.passthru.extraBinDeps or [ ]) selectedVoices);
+  extraLibs = lib.unique (lib.concatMap (v: v.passthru.extraLibDeps or [ ]) selectedVoices);
+  voiceSiteInit = lib.concatMapStrings (v: v.passthru.siteInit or "") selectedVoices;
+
+  mbrolaPackage = lib.findFirst (p: lib.getName p == "mbrola") null extraBins;
+
+  defaultVoiceSiteInit = lib.optionalString (
+    defaultVoice != null
+  ) "(set! voice_default 'voice_${defaultVoice})\n";
+  combinedSiteInit = voiceSiteInit + defaultVoiceSiteInit + extraSiteInit;
+in
+symlinkJoin {
+  name = "${festival.pname}-with-voices";
+  paths = [ festival ] ++ selectedVoices ++ extraLibs;
+  meta = festival.meta;
+  nativeBuildInputs = [ makeWrapper ];
+  postBuild = ''
+    for bin in $out/bin/*; do
+      if [ -e "$bin" ]; then
+        if [[ "$(basename "$bin")" != *"-wrapped" ]]; then
+          wrapProgram "$bin" \
+            --set-default FESTLIBDIR "$out/lib" \
+            --prefix PATH : "${
+              lib.makeBinPath (
+                lib.optionals withSpeechdSupport [
+                  glibc
+                  sox
+                ]
+                ++ extraBins
+              )
+            }"
+        fi
+      fi
+    done
+
+    ${lib.optionalString (combinedSiteInit != "") ''
+      cp --remove-destination $(realpath $out/lib/siteinit.scm) $out/lib/siteinit.scm
+      chmod u+w $out/lib/siteinit.scm
+      substituteInPlace $out/lib/siteinit.scm \
+        --replace-fail \
+          "(provide 'siteinit)" \
+          ""
+      cat >> $out/lib/siteinit.scm << 'EOF'
+      ${combinedSiteInit}
+      (provide 'siteinit)
+      EOF
+    ''}
+
+    ${lib.optionalString (mbrolaPackage != null) ''
+      cp --remove-destination $(realpath $out/lib/mbrola.scm) $out/lib/mbrola.scm
+      substituteInPlace $out/lib/mbrola.scm \
+        --replace-fail \
+          '"/cstr/external/mbrola/mbrola"' \
+          '"${mbrolaPackage}/bin/mbrola"'
+    ''}
+  '';
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 43d8564f9e2a..a6a1c12b775e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6713,6 +6713,8 @@ with pkgs;
     libsOnly = true;
   };
 
+  festivalVoices = recurseIntoAttrs (callPackage ../by-name/fe/festival/voices { });
+
   speex = callPackage ../development/libraries/speex {
     fftw = fftwFloat;
   };
