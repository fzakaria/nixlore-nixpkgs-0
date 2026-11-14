From: "Rimapus" <matthias.y@outlook.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gnupg: add dirmngr settings option
Date: Sat, 14 Nov 2026 21:22:13 +0000
Message-ID: <588354.patch.fcda45ab659f@nixpkgs.nixlore.dev>
In-Reply-To: <588354@nixpkgs.nixlore.dev>
References: <588354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588354/commits/fcda45ab659f505ebb87d1b7c90863b18ac04f52
X-GitHub-Login: Rimapus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generate /etc/gnupg/dirmngr.conf from a settings attribute set, mirroring the existing gpg-agent configuration. Boolean values render as bare flags because dirmngr options such as allow-version-check do not take an argument.

Assisted-by: OpenCode (DeepSeek V4.1 Flash Free)
---
 nixos/modules/programs/gnupg.nix | 22 ++++++++++++++++++++++
 nixos/tests/gnupg.nix            |  4 ++++
 2 files changed, 26 insertions(+)

diff --git a/nixos/modules/programs/gnupg.nix b/nixos/modules/programs/gnupg.nix
index f78713ed8428..94d0152be55d 100644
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
@@ -101,6 +107,18 @@ in
         Enables GnuPG network certificate management daemon with socket-activation for every user session.
       '';
     };
+
+    dirmngr.settings = mkOption {
+      type = gnupgSettingsFormat.type;
+      default = { };
+      example = {
+        allow-version-check = true;
+      };
+      description = ''
+        Configuration for /etc/gnupg/dirmngr.conf.
+        See {manpage}`dirmngr(1)` for supported options.
+      '';
+    };
   };
 
   config = mkIf cfg.agent.enable {
@@ -111,6 +129,10 @@ in
     environment.etc."gnupg/gpg-agent.conf".source =
       agentSettingsFormat.generate "gpg-agent.conf" cfg.agent.settings;
 
+    environment.etc."gnupg/dirmngr.conf" = mkIf (cfg.dirmngr.settings != { }) {
+      source = gnupgSettingsFormat.generate "dirmngr.conf" cfg.dirmngr.settings;
+    };
+
     # This overrides the systemd user unit shipped with the gnupg package
     systemd.user.services.gpg-agent = {
       unitConfig = {
diff --git a/nixos/tests/gnupg.nix b/nixos/tests/gnupg.nix
index 5f3e731508d4..9326965d0bf2 100644
--- a/nixos/tests/gnupg.nix
+++ b/nixos/tests/gnupg.nix
@@ -43,6 +43,7 @@
 
       programs.gnupg.agent.enable = true;
       programs.gnupg.agent.enableSSHSupport = true;
+      programs.gnupg.dirmngr.settings.allow-version-check = true;
     };
 
   testScript = ''
@@ -62,6 +63,9 @@
     with subtest("Wait for the autologin"):
         machine.wait_until_tty_matches("1", "alice@machine")
 
+    with subtest("Can configure dirmngr"):
+        machine.succeed("grep -qx allow-version-check /etc/gnupg/dirmngr.conf")
+
     with subtest("Can generate a PGP key"):
         # Note: this needs a tty because of pinentry
         machine.send_chars("gpg --gen-key\n")
