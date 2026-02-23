From: "n" <54501296+2hexed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/google-chrome: init
Date: Mon, 23 Feb 2026 17:17:37 +0000
Message-ID: <493396.patch.1a06314fe1dd@nixpkgs.nixlore.dev>
In-Reply-To: <493396@nixpkgs.nixlore.dev>
References: <493396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493396/commits/1a06314fe1ddb4eb8e56eff16912198e16b22a14
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix            |  1 +
 nixos/modules/programs/google-chrome.nix | 68 ++++++++++++++++++++++++
 2 files changed, 69 insertions(+)
 create mode 100644 nixos/modules/programs/google-chrome.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 5903916b62a7..601688524b3c 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -230,6 +230,7 @@
   ./programs/gnome-disks.nix
   ./programs/gnome-terminal.nix
   ./programs/gnupg.nix
+  ./programs/google-chrome.nix
   ./programs/gpaste.nix
   ./programs/gphoto2.nix
   ./programs/gpu-screen-recorder.nix
diff --git a/nixos/modules/programs/google-chrome.nix b/nixos/modules/programs/google-chrome.nix
new file mode 100644
index 000000000000..acc298b56cf7
--- /dev/null
+++ b/nixos/modules/programs/google-chrome.nix
@@ -0,0 +1,68 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.programs.google-chrome;
+in
+{
+  options.programs.google-chrome = {
+    enable = lib.mkEnableOption "Google Chrome browser";
+    package = lib.mkPackageOption pkgs "google-chrome" { };
+
+    extensions = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
+      default = [ ];
+      example = [
+        "cjpalhdlnbpafiamejdnhcphjbkeiagm" # uBlock Origin
+        "nngceckbapebfimnlniiiahkandclblb" # Bitwarden
+      ];
+      description = "List of Chrome extension IDs to force install.";
+    };
+
+    commandLineArgs = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
+      default = [ ];
+      example = [
+        "--disable-gpu"
+        "--enable-features=VaapiVideoDecoder"
+      ];
+      description = "Extra command line arguments passed to Google Chrome.";
+    };
+
+    policies = lib.mkOption {
+      type = lib.types.attrs;
+      default = { };
+      example = {
+        HomepageLocation = "https://nixos.org";
+        PasswordManagerEnabled = false;
+      };
+      description = "Chrome enterprise policies written to managed policies JSON.";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [
+      (cfg.package.override {
+        commandLineArgs = cfg.commandLineArgs;
+      })
+    ];
+
+    environment.etc."opt/chrome/policies/managed/nixos.json".text =
+      let
+        extensionList = map (id: "${id};https://clients2.google.com/service/update2/crx") cfg.extensions;
+
+        finalPolicies = lib.recursiveUpdate cfg.policies (
+          lib.optionalAttrs (cfg.extensions != [ ]) {
+            ExtensionInstallForcelist = extensionList;
+          }
+        );
+      in
+      builtins.toJSON finalPolicies;
+
+    environment.sessionVariables.GOOGLE_CHROME_EXTRA_ARGS = lib.concatStringsSep " " cfg.commandLineArgs;
+  };
+}
