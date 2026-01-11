From: "Majiir Paktu" <majiir@nabaal.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos: enable pam_umask for sessions
Date: Sun, 11 Jan 2026 20:47:31 +0000
Message-ID: <479143.patch.561a935813e0@nixpkgs.nixlore.dev>
In-Reply-To: <479143@nixpkgs.nixlore.dev>
References: <479143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479143/commits/561a935813e034dd77686d059fef056103426e70
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This sets enableUMask for any PAM service that already enables
startSession.
---
 nixos/modules/programs/shadow.nix                  | 1 +
 nixos/modules/services/display-managers/greetd.nix | 1 +
 nixos/modules/services/display-managers/lemurs.nix | 1 +
 nixos/modules/services/display-managers/ly.nix     | 1 +
 nixos/modules/services/monitoring/cockpit.nix      | 1 +
 nixos/modules/services/networking/ssh/sshd.nix     | 1 +
 nixos/modules/services/networking/xrdp.nix         | 1 +
 nixos/modules/system/boot/systemd/user.nix         | 1 +
 8 files changed, 8 insertions(+)

diff --git a/nixos/modules/programs/shadow.nix b/nixos/modules/programs/shadow.nix
index 2ab47ddabdfd..47ecb2c68de2 100644
--- a/nixos/modules/programs/shadow.nix
+++ b/nixos/modules/programs/shadow.nix
@@ -250,6 +250,7 @@ in
         groupdel.rootOK = true;
         login = {
           startSession = true;
+          enableUMask = true;
           allowNullPassword = true;
           showMotd = true;
           updateWtmp = true;
diff --git a/nixos/modules/services/display-managers/greetd.nix b/nixos/modules/services/display-managers/greetd.nix
index dd0d6a04effe..7eacc7388423 100644
--- a/nixos/modules/services/display-managers/greetd.nix
+++ b/nixos/modules/services/display-managers/greetd.nix
@@ -78,6 +78,7 @@ in
     security.pam.services.greetd = {
       allowNullPassword = true;
       startSession = true;
+      enableUMask = true;
       enableGnomeKeyring = lib.mkDefault config.services.gnome.gnome-keyring.enable;
     };
 
diff --git a/nixos/modules/services/display-managers/lemurs.nix b/nixos/modules/services/display-managers/lemurs.nix
index 9b1bc620d694..e54dba03ced3 100644
--- a/nixos/modules/services/display-managers/lemurs.nix
+++ b/nixos/modules/services/display-managers/lemurs.nix
@@ -59,6 +59,7 @@ in
     security.pam.services.lemurs = {
       unixAuth = true;
       startSession = true;
+      enableUMask = true;
       # See https://github.com/coastalwhite/lemurs/issues/166
       setLoginUid = false;
       enableGnomeKeyring = lib.mkDefault config.services.gnome.gnome-keyring.enable;
diff --git a/nixos/modules/services/display-managers/ly.nix b/nixos/modules/services/display-managers/ly.nix
index 073f26e16b1a..9a1024d7ecbb 100644
--- a/nixos/modules/services/display-managers/ly.nix
+++ b/nixos/modules/services/display-managers/ly.nix
@@ -100,6 +100,7 @@ in
     security.pam.services = {
       ly = {
         startSession = true;
+        enableUMask = true;
         unixAuth = true;
         enableGnomeKeyring = lib.mkDefault config.services.gnome.gnome-keyring.enable;
       };
diff --git a/nixos/modules/services/monitoring/cockpit.nix b/nixos/modules/services/monitoring/cockpit.nix
index 8a7192f635eb..5dc29d91d176 100644
--- a/nixos/modules/services/monitoring/cockpit.nix
+++ b/nixos/modules/services/monitoring/cockpit.nix
@@ -120,6 +120,7 @@ in
 
     security.pam.services.cockpit = {
       startSession = true;
+      enableUMask = true;
     };
 
     networking.firewall.allowedTCPPorts = mkIf cfg.openFirewall [ cfg.port ];
diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
index 68dc37c3de36..f9590bd64f36 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -805,6 +805,7 @@ in
 
       security.pam.services.sshd = lib.mkIf (cfg.settings.UsePAM == true) {
         startSession = true;
+        enableUMask = true;
         showMotd = true;
         unixAuth = if cfg.settings.PasswordAuthentication == true then true else false;
       };
diff --git a/nixos/modules/services/networking/xrdp.nix b/nixos/modules/services/networking/xrdp.nix
index dd322f468f3b..18f000392ed6 100644
--- a/nixos/modules/services/networking/xrdp.nix
+++ b/nixos/modules/services/networking/xrdp.nix
@@ -218,6 +218,7 @@ in
       security.pam.services.xrdp-sesman = {
         allowNullPassword = true;
         startSession = true;
+        enableUMask = true;
       };
 
     })
diff --git a/nixos/modules/system/boot/systemd/user.nix b/nixos/modules/system/boot/systemd/user.nix
index d9a9631fba92..97362d87f30e 100644
--- a/nixos/modules/system/boot/systemd/user.nix
+++ b/nixos/modules/system/boot/systemd/user.nix
@@ -234,6 +234,7 @@ in
       # Ensure that pam_systemd gets included. This is special-cased
       # in systemd to provide XDG_RUNTIME_DIR.
       startSession = true;
+      enableUMask = true;
       # Disable pam_mount in systemd-user to prevent it from being called
       # multiple times during login, because it will prevent pam_mount from
       # unmounting the previously mounted volumes.
