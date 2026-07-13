From: "Rasmus Enevoldsen" <rasmus@enev.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] nixos/speechd: add mary submodule and test
Date: Mon, 13 Jul 2026 17:57:36 +0000
Message-ID: <541549.patch.f2ea0c4bb84d@nixpkgs.nixlore.dev>
In-Reply-To: <541549@nixpkgs.nixlore.dev>
References: <541549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541549/commits/f2ea0c4bb84d69dc34123e2e1f3dc1fd5bc01dc8
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../accessibility/speechd-modules/mary.nix    | 162 ++++++++++++++++++
 .../services/accessibility/speechd.nix        |   1 +
 nixos/tests/speechd/default.nix               |  22 +++
 3 files changed, 185 insertions(+)
 create mode 100644 nixos/modules/services/accessibility/speechd-modules/mary.nix

diff --git a/nixos/modules/services/accessibility/speechd-modules/mary.nix b/nixos/modules/services/accessibility/speechd-modules/mary.nix
new file mode 100644
index 000000000000..e478b431d4da
--- /dev/null
+++ b/nixos/modules/services/accessibility/speechd-modules/mary.nix
@@ -0,0 +1,162 @@
+{
+  lib,
+  pkgs,
+  mkEnableOption,
+  mkOption,
+  mkExtraConfigOption,
+  ...
+}:
+{
+  type = lib.types.submodule {
+    options = {
+      enable = mkEnableOption "Mary text to speech output module";
+
+      port = mkOption {
+        type = lib.types.port;
+        default = 59125;
+        description = ''
+          MaryTTS server port.
+
+          Set the {var}`GenericPortDependency`.
+        '';
+        example = 44545;
+      };
+
+      host = mkOption {
+        type = lib.types.str;
+        default = "localhost";
+        description = ''
+          MaryTTS server host address.
+
+          Sets the host in the {var}`GenericExecuteSynth` curl command.
+        '';
+        example = "192.168.1.10";
+      };
+
+      defaultVoice = mkOption {
+        type = lib.types.str;
+        default = "dfki-spike";
+        description = ''
+          Default MaryTTS voice to use.
+          Must match a voice name from an {var}`AddVoice` directive.
+
+          Sets {var}`DefaultVoice`.
+        '';
+        example = "cmu-slt";
+      };
+
+      debug = mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = ''
+          Enable debug output.
+        '';
+        example = true;
+      };
+
+      extraConfig = mkExtraConfigOption { };
+    };
+  };
+
+  displayName = "MaryTTS";
+  confFile = "mary-generic.conf";
+  generateEtc =
+    modCfg:
+    let
+      mktemp = "${pkgs.coreutils}/bin/mktemp";
+      curl = "${pkgs.curl}/bin/curl";
+      xxd = "${pkgs.tinyxxd}/bin/xxd";
+      tr = "${pkgs.coreutils}/bin/tr";
+      sed = "${pkgs.gnused}/bin/sed";
+      sox = "${pkgs.sox}/bin/sox";
+    in
+    lib.optionalAttrs modCfg.enable {
+      "speech-dispatcher/modules/mary.conf".text = ''
+        Debug ${if modCfg.debug then "1" else "0"}
+
+        GenericExecuteSynth "tmp=$(${mktemp} --suffix=.wav) && \
+        ${curl} \"http://${modCfg.host}:${toString modCfg.port}/process?INPUT_TEXT=`printf %s \'$DATA\' | ${xxd} -plain | \
+        ${tr} -d '\\n' | ${sed} 's/\\\(..\\\)/%\\\1/g'`&INPUT_TYPE=TEXT&OUTPUT_TYPE=AUDIO&AUDIO=WAVE_FILE&LOCALE=$LANGUAGE&VOICE=$VOICE\" | \
+        ${sox} -v $VOLUME \"$tmp\" tempo $RATE pitch $PITCH norm && $PLAY_COMMAND \"$tmp\"; \
+        rm -f \"$tmp\""
+
+        GenericCmdDependency "${curl}"
+        GenericPortDependency ${toString modCfg.port}
+        GenericSoundIconFolder "${pkgs.sound-icons}/share/sounds/sound-icons/"
+
+        GenericPunctNone ""
+        GenericPunctSome "--punct=\"()[]{};:\""
+        GenericPunctMost "--punct=\"()[]{};:\""
+        GenericPunctAll "--punct"
+
+        GenericLanguage  "en" "en_GB" "utf-8"
+        GenericLanguage  "en" "en_US" "utf-8"
+
+        GenericDefaultCharset "utf-8"
+
+        #English GB
+        AddVoice        "en_GB"    "MALE1"         "dfki-spike"
+        AddVoice        "en_GB"    "FEMALE1"       "dfki-prudence"
+        AddVoice        "en_GB"    "CHILD_FEMALE"  "dfki-poppy"
+        AddVoice        "en_GB"    "MALE2"         "dfki-obadiah"
+
+        #English US
+        AddVoice        "en_US"    "MALE1"         "cmu-bdl"
+        AddVoice        "en_US"    "MALE2"         "cmu-rms"
+        AddVoice        "en_US"    "FEMALE1"       "cmu-slt"
+
+        #German
+        AddVoice        "de"    "MALE1"         "dfki-pavoque-styles"
+        AddVoice        "de"    "FEMALE1"       "bits1"
+        AddVoice        "de"    "MALE2"         "bits2"
+        AddVoice        "de"    "MALE3"         "bits3"
+        AddVoice        "de"    "FEMALE2"       "bits4"
+        AddVoice        "de"    "MALE4"         "dfki-pavoque-neutral"
+
+        #Turkish
+        AddVoice        "tr"    "MALE1"         "dfki-ot"
+
+        #French
+        AddVoice        "fr"    "FEMALE1"       "upmc-jessica"
+        AddVoice        "fr"    "MALE1"         "upmc-pierre"
+        AddVoice        "fr"    "FEMALE2"       "enst-camille"
+        AddVoice        "fr"    "MALE2"         "enst-dennys-hsmm"
+
+        #Telugu
+        AddVoice        "te"    "FEMALE1"       "cmu-nk-hsmm"
+
+        #Italian
+        AddVoice        "it"    "FEMALE1"       "istc-lucia-hsmm"
+
+        DefaultVoice ${modCfg.defaultVoice}
+
+        GenericRateAdd          1
+        GenericPitchAdd         1
+        GenericVolumeAdd        1
+
+        GenericRateMultiply     1
+        GenericPitchMultiply 750
+        GenericVolumeMultiply 2
+
+        GenericRateForceInteger     0
+        GenericPitchForceInteger    1
+        GenericVolumeForceInteger   0
+      ''
+      + "\n"
+      + modCfg.extraConfig;
+    };
+
+  assertions =
+    modCfg:
+    lib.mapAttrsToList
+      (directive: option: {
+        assertion = !(lib.hasInfix directive modCfg.extraConfig);
+        message = ''
+          `services.speechd.modules.mary.extraConfig` contains an ${directive} directive.
+          Use `services.speechd.modules.mary.${option}` instead.
+        '';
+      })
+      {
+        GenericPortDependency = "port";
+      };
+}
diff --git a/nixos/modules/services/accessibility/speechd.nix b/nixos/modules/services/accessibility/speechd.nix
index 320ed7c76ca0..efe25fdb056d 100644
--- a/nixos/modules/services/accessibility/speechd.nix
+++ b/nixos/modules/services/accessibility/speechd.nix
@@ -82,6 +82,7 @@ let
             # keep-sorted start case=no
             espeakNg = "espeak-ng";
             flite = "flite";
+            mary = "mary";
             pico = "pico";
             #keep-sorted end
           };
diff --git a/nixos/tests/speechd/default.nix b/nixos/tests/speechd/default.nix
index eeef72bc5ba9..8c75930fca2d 100644
--- a/nixos/tests/speechd/default.nix
+++ b/nixos/tests/speechd/default.nix
@@ -45,6 +45,28 @@
       moduleConfig.debug = true;
     }
   );
+  mary = runTest (
+    import ./module-test.nix {
+      inherit lib;
+      defaultModule = "mary";
+      moduleConfig = {
+        debug = true;
+        port = 5646;
+      };
+      extraNodeConfig = {
+        services.marytts = {
+          enable = true;
+          port = 5646;
+          voices = [
+            (pkgs.fetchzip {
+              url = "https://github.com/marytts/voice-bits1-hsmm/releases/download/v5.2/voice-bits1-hsmm-5.2.zip";
+              hash = "sha256-1nK+qZxjumMev7z5lgKr660NCKH5FDwvZ9sw/YYYeaA=";
+            })
+          ];
+        };
+      };
+    }
+  );
   pico = runTest (
     import ./module-test.nix {
       inherit lib;
