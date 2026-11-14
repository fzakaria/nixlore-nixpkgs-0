From: "Rimapus" <matthias.y@outlook.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gnupg: render agent boolean settings as flags
Date: Sat, 14 Nov 2026 21:25:23 +0000
Message-ID: <588356.patch.1a0be42bd904@nixpkgs.nixlore.dev>
In-Reply-To: <588356@nixpkgs.nixlore.dev>
References: <588356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588356/commits/1a0be42bd9047b55f209fc42cc97626f5ff74f2a
X-GitHub-Login: Rimapus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gpg-agent rejects flag options with an argument, so disable-scdaemon = true was rendered as "disable-scdaemon true" and broke startup. Use the shared GnuPG settings formatter so booleans render as bare flags.

Assisted-by: OpenCode (DeepSeek V4.1 Flash Free)
---
 nixos/modules/programs/gnupg.nix | 11 +++++++----
 nixos/tests/gnupg.nix            |  4 ++++
 2 files changed, 11 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/programs/gnupg.nix b/nixos/modules/programs/gnupg.nix
index f78713ed8428..2fa9aa475114 100644
--- a/nixos/modules/programs/gnupg.nix
+++ b/nixos/modules/programs/gnupg.nix
@@ -17,8 +17,10 @@ let
 
   cfg = config.programs.gnupg;
 
-  agentSettingsFormat = pkgs.formats.keyValue {
-    mkKeyValue = lib.generators.mkKeyValueDefault { } " ";
+  gnupgSettingsFormat = pkgs.formats.keyValue {
+    mkKeyValue =
+      key: value: if lib.isBool value then lib.optionalString value key else "${key} ${toString value}";
+    listsAsDuplicateKeys = true;
   };
 in
 {
@@ -83,10 +85,11 @@ in
     };
 
     agent.settings = mkOption {
-      type = agentSettingsFormat.type;
+      type = gnupgSettingsFormat.type;
       default = { };
       example = {
         default-cache-ttl = 600;
+        disable-scdaemon = true;
       };
       description = ''
         Configuration for /etc/gnupg/gpg-agent.conf.
@@ -109,7 +112,7 @@ in
     };
 
     environment.etc."gnupg/gpg-agent.conf".source =
-      agentSettingsFormat.generate "gpg-agent.conf" cfg.agent.settings;
+      gnupgSettingsFormat.generate "gpg-agent.conf" cfg.agent.settings;
 
     # This overrides the systemd user unit shipped with the gnupg package
     systemd.user.services.gpg-agent = {
diff --git a/nixos/tests/gnupg.nix b/nixos/tests/gnupg.nix
index 5f3e731508d4..127867c75c56 100644
--- a/nixos/tests/gnupg.nix
+++ b/nixos/tests/gnupg.nix
@@ -43,6 +43,7 @@
 
       programs.gnupg.agent.enable = true;
       programs.gnupg.agent.enableSSHSupport = true;
+      programs.gnupg.agent.settings.disable-scdaemon = true;
     };
 
   testScript = ''
@@ -62,6 +63,9 @@
     with subtest("Wait for the autologin"):
         machine.wait_until_tty_matches("1", "alice@machine")
 
+    with subtest("Can configure the agent"):
+        machine.succeed("grep -qx disable-scdaemon /etc/gnupg/gpg-agent.conf")
+
     with subtest("Can generate a PGP key"):
         # Note: this needs a tty because of pinentry
         machine.send_chars("gpg --gen-key\n")
