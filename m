From: "Rasmus Enevoldsen" <rasmus@enev.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] nixos/programs/festival: init
Date: Sat, 27 Jun 2026 18:36:01 +0000
Message-ID: <536089.patch.a644352ec4db@nixpkgs.nixlore.dev>
In-Reply-To: <536089@nixpkgs.nixlore.dev>
References: <536089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536089/commits/a644352ec4dba09c53304a81c2067389fd8fdaa4
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Sonnet 4.6 Low
---
 nixos/modules/module-list.nix       |  1 +
 nixos/modules/programs/festival.nix | 98 +++++++++++++++++++++++++++++
 2 files changed, 99 insertions(+)
 create mode 100644 nixos/modules/programs/festival.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index bf8283bd0b02..00f4022d198d 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -214,6 +214,7 @@
   ./programs/extra-container.nix
   ./programs/fcast-receiver.nix
   ./programs/feedbackd.nix
+  ./programs/festival.nix
   ./programs/firefox.nix
   ./programs/firejail.nix
   ./programs/fish.nix
diff --git a/nixos/modules/programs/festival.nix b/nixos/modules/programs/festival.nix
new file mode 100644
index 000000000000..1b9089b8973a
--- /dev/null
+++ b/nixos/modules/programs/festival.nix
@@ -0,0 +1,98 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  inherit (lib)
+    literalExpression
+    mkIf
+    mkOption
+    types
+    ;
+
+  cfg = config.programs.festival;
+
+in
+{
+  options = {
+    programs.festival = {
+      enable = lib.mkEnableOption "Festival";
+
+      package = lib.mkPackageOption pkgs "festival" { };
+
+      defaultVoice = mkOption {
+        type = types.functionTo types.package;
+        default = voices: voices.kal_diphone;
+        defaultText = literalExpression "voices: voices.kal_diphone";
+        example = literalExpression "voices: voices.cmu_us_slt_cg";
+        description = ''
+          The voice Festival should use by default. The voice is automatically
+          included — you do not need to repeat it in {option}`extraVoices`.
+        '';
+      };
+
+      extraVoices = mkOption {
+        default = _voices: [ ];
+        type = types.functionTo (types.listOf types.package);
+        defaultText = literalExpression "voices: [ ]";
+        example = literalExpression "voices: with voices; [ kal_diphone cmu_us_aew ]";
+        description = ''
+          Extra voices available to Festival.
+        '';
+      };
+
+      extraSiteInit = mkOption {
+        type = types.lines;
+        default = "";
+        example = ''
+          (Parameter.set 'Audio_Method 'Audio_Command)
+          (Parameter.set 'Audio_Command "''${alsa-utils}/bin/aplay -q -c 1 -t raw -f s16 -r $SR $FILE")
+        '';
+        description = ''
+          Extra Scheme code to append to Festival's {file}`siteinit.scm`.
+          Uses can be found in the Festival manual.
+        '';
+      };
+
+      speechdSupport = mkOption {
+        type = types.bool;
+        default = true;
+        description = ''
+          Enables support for interoperability on Festival's side between Festival and speech-dispatcher.
+          Note:
+           - Do not add too many voices to Festival
+           - Festival still needs to be available as a daemon (see {option}`sevices.festival`)
+        '';
+      };
+
+      finalPackage = mkOption {
+        type = types.package;
+        visible = false;
+        readOnly = true;
+        description = ''
+          The Festival package including any overrides and extra voices.
+        '';
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    programs.festival.finalPackage =
+      let
+        defaultVoicePkg = cfg.defaultVoice cfg.package.packages;
+        allVoices = voices: cfg.extraVoices voices ++ [ (cfg.defaultVoice voices) ];
+      in
+      (cfg.package.override { withSpeechdSupport = cfg.speechdSupport; }).withSiteInitConfig allVoices {
+        defaultVoice = defaultVoicePkg.passthru.voiceName;
+        extraSiteInit = cfg.extraSiteInit;
+      };
+
+    environment.systemPackages = [ cfg.finalPackage ];
+  };
+
+  meta = {
+    maintainers = with lib.maintainers; [ WiredMic ];
+  };
+}
