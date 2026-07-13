From: "Rasmus Enevoldsen" <rasmus@enev.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] nixos/speechd: add festival submodule
Date: Mon, 13 Jul 2026 17:57:37 +0000
Message-ID: <541549.patch.88f72b32316a@nixpkgs.nixlore.dev>
In-Reply-To: <541549@nixpkgs.nixlore.dev>
References: <541549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541549/commits/88f72b32316a317b8630b779f34189d05026ea8a
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../speechd-modules/festival.nix              | 80 +++++++++++++++++++
 .../services/accessibility/speechd.nix        |  1 +
 2 files changed, 81 insertions(+)
 create mode 100644 nixos/modules/services/accessibility/speechd-modules/festival.nix

diff --git a/nixos/modules/services/accessibility/speechd-modules/festival.nix b/nixos/modules/services/accessibility/speechd-modules/festival.nix
new file mode 100644
index 000000000000..891190211414
--- /dev/null
+++ b/nixos/modules/services/accessibility/speechd-modules/festival.nix
@@ -0,0 +1,80 @@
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
+      enable = mkEnableOption "Festival text to speech output module";
+      port = mkOption {
+        type = lib.types.port;
+        default = 1314;
+        description = ''
+          Festival server port.
+          Set the {var}`FestivalServerPort`.
+        '';
+        example = 6456;
+      };
+      host = mkOption {
+        type = lib.types.str;
+        default = "localhost";
+        description = ''
+          Festival server host address.
+          Set the {var}`FestivalServerHost`.
+        '';
+        example = "127.0.0.1";
+      };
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
+  # FIXME Remove this comment when PR 536089 is merged
+  # https://github.com/NixOS/nixpkgs/pull/536089
+  #
+  # Festival is not packaged in Nixpkgs.
+  # However, it works on a server/client model.
+  # Festival does not need to run on the same
+  # machine as Speechd
+  visible = true;
+  displayName = "Festival";
+  binary = "sd_festival";
+  confFile = "festival.conf";
+  generateEtc =
+    modCfg:
+    lib.optionalAttrs modCfg.enable {
+      "speech-dispatcher/modules/festival.conf".text = ''
+        Debug ${if modCfg.debug then "1" else "0"}
+        FestivalServerHost ${toString modCfg.host}
+        FestivalServerPort ${toString modCfg.port}
+      ''
+      + "\n"
+      + modCfg.extraConfig;
+    };
+  assertions =
+    modCfg:
+    lib.mapAttrsToList
+      (directive: option: {
+        assertion = !(lib.hasInfix directive modCfg.extraConfig);
+        message = ''
+          `services.speechd.modules.festival.extraConfig` contains an ${directive} directive.
+          Use `services.speechd.modules.festival.${option}` instead.
+        '';
+      })
+      {
+        FestivalServerPort = "port";
+        FestivalServerHost = "host";
+      };
+}
diff --git a/nixos/modules/services/accessibility/speechd.nix b/nixos/modules/services/accessibility/speechd.nix
index efe25fdb056d..ad2cf4bbadc7 100644
--- a/nixos/modules/services/accessibility/speechd.nix
+++ b/nixos/modules/services/accessibility/speechd.nix
@@ -81,6 +81,7 @@ let
           {
             # keep-sorted start case=no
             espeakNg = "espeak-ng";
+            festival = "festival";
             flite = "flite";
             mary = "mary";
             pico = "pico";
