From: "Rimapus" <matthias.y@outlook.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gnupg: add scdaemon settings option
Date: Sat, 14 Nov 2026 21:12:15 +0000
Message-ID: <588351.patch.753395eb0754@nixpkgs.nixlore.dev>
In-Reply-To: <588351@nixpkgs.nixlore.dev>
References: <588351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588351/commits/753395eb0754cc168fb91e66677269da59e9a40a
X-GitHub-Login: Rimapus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generate /etc/gnupg/scdaemon.conf from a settings attribute set, mirroring the existing gpg-agent configuration. Boolean values render as bare flags because scdaemon options such as disable-ccid do not take an argument.

Assisted-by: OpenCode (DeepSeek V4.1 Flash Free)
---
 nixos/modules/programs/gnupg.nix | 22 ++++++++++++++++++++++
 nixos/tests/gnupg.nix            |  4 ++++
 2 files changed, 26 insertions(+)

diff --git a/nixos/modules/programs/gnupg.nix b/nixos/modules/programs/gnupg.nix
index f78713ed8428..f3f5106c902b 100644
--- a/nixos/modules/programs/gnupg.nix
+++ b/nixos/modules/programs/gnupg.nix
@@ -20,6 +20,12 @@ let
   agentSettingsFormat = pkgs.formats.keyValue {
     mkKeyValue = lib.generators.mkKeyValueDefault { } " ";
   };
+
+  gnupgSettingsFormat = pkgs.formats.keyValue {
+    mkKeyValue =
+      key: value: if lib.isBool value then lib.optionalString value key else "${key} ${toString value}";
+    listsAsDuplicateKeys = true;
+  };
 in
 {
   imports = [
@@ -94,6 +100,18 @@ in
       '';
     };
 
+    scdaemon.settings = mkOption {
+      type = gnupgSettingsFormat.type;
+      default = { };
+      example = {
+        disable-ccid = true;
+      };
+      description = ''
+        Configuration for /etc/gnupg/scdaemon.conf.
+        See {manpage}`scdaemon(1)` for supported options.
+      '';
+    };
+
     dirmngr.enable = mkOption {
       type = types.bool;
       default = false;
@@ -111,6 +129,10 @@ in
     environment.etc."gnupg/gpg-agent.conf".source =
       agentSettingsFormat.generate "gpg-agent.conf" cfg.agent.settings;
 
+    environment.etc."gnupg/scdaemon.conf" = mkIf (cfg.scdaemon.settings != { }) {
+      source = gnupgSettingsFormat.generate "scdaemon.conf" cfg.scdaemon.settings;
+    };
+
     # This overrides the systemd user unit shipped with the gnupg package
     systemd.user.services.gpg-agent = {
       unitConfig = {
diff --git a/nixos/tests/gnupg.nix b/nixos/tests/gnupg.nix
index 5f3e731508d4..fa8491806335 100644
--- a/nixos/tests/gnupg.nix
+++ b/nixos/tests/gnupg.nix
@@ -43,6 +43,7 @@
 
       programs.gnupg.agent.enable = true;
       programs.gnupg.agent.enableSSHSupport = true;
+      programs.gnupg.scdaemon.settings.disable-ccid = true;
     };
 
   testScript = ''
@@ -62,6 +63,9 @@
     with subtest("Wait for the autologin"):
         machine.wait_until_tty_matches("1", "alice@machine")
 
+    with subtest("Can configure scdaemon"):
+        machine.succeed("grep -qx disable-ccid /etc/gnupg/scdaemon.conf")
+
     with subtest("Can generate a PGP key"):
         # Note: this needs a tty because of pinentry
         machine.send_chars("gpg --gen-key\n")
