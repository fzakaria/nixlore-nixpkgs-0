From: =?utf-8?q?Kalle_Ahlstr=C3=B6m?= <kalle.ahlstrom@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/intune: enable daemon socket and agent timer
Date: Wed, 09 Sep 2026 18:52:23 +0000
Message-ID: <561698.patch.295b89dc95f6@nixpkgs.nixlore.dev>
In-Reply-To: <561698@nixpkgs.nixlore.dev>
References: <561698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561698/commits/295b89dc95f6cbf3164eb7ad802c18b2c7d05620
X-GitHub-Login: kahlstrm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6)
---
 nixos/modules/services/security/intune.nix | 2 ++
 nixos/tests/intune.nix                     | 7 +++++++
 2 files changed, 9 insertions(+)

diff --git a/nixos/modules/services/security/intune.nix b/nixos/modules/services/security/intune.nix
index 59ae735a1a8c..f0c831240c09 100644
--- a/nixos/modules/services/security/intune.nix
+++ b/nixos/modules/services/security/intune.nix
@@ -27,6 +27,8 @@ in
       pkgs.microsoft-identity-broker
       pkgs.intune-portal
     ];
+    systemd.sockets.intune-daemon.wantedBy = [ "sockets.target" ];
+    systemd.user.timers.intune-agent.wantedBy = [ "graphical-session.target" ];
 
     systemd.tmpfiles.packages = [ pkgs.intune-portal ];
     services.dbus.packages = [ pkgs.microsoft-identity-broker ];
diff --git a/nixos/tests/intune.nix b/nixos/tests/intune.nix
index 3a271353a22c..943bc16acd9f 100644
--- a/nixos/tests/intune.nix
+++ b/nixos/tests/intune.nix
@@ -36,6 +36,10 @@
   testScript = ''
     start_all()
 
+    machine.wait_for_unit("sockets.target")
+    machine.succeed("systemctl is-enabled intune-daemon.socket")
+    machine.wait_for_unit("intune-daemon.socket")
+
     # Check System Daemons successfully start
     machine.succeed("systemctl start microsoft-identity-device-broker.service")
     machine.succeed("systemctl start intune-daemon.service")
@@ -43,6 +47,9 @@
     # Check User Daemons and intune-portal execurtable works
     # Going any further than starting it would require internet access and a microsoft account
     machine.wait_for_x()
+    machine.wait_for_unit("graphical-session.target", user="alice")
+    machine.succeed("su - alice -c 'systemctl --user is-enabled intune-agent.timer'")
+    machine.wait_for_unit("intune-agent.timer", user="alice")
     # TODO: This needs an unlocked user keychain before it will work
     #machine.succeed("su - alice -c 'systemctl start --user microsoft-identity-broker.service'")
     machine.succeed("su - alice -c 'systemctl start --user intune-agent.service'")
