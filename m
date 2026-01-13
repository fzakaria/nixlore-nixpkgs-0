From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/opentabletdriver: fix "Daemon is already running"
Date: Tue, 13 Jan 2026 14:10:27 +0000
Message-ID: <479695.patch.de6b512764fa@nixpkgs.nixlore.dev>
In-Reply-To: <479695@nixpkgs.nixlore.dev>
References: <479695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479695/commits/de6b512764fa0fc61b691573e3b0566112f8c829
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue was observed after GNOME 48 -> 49 update.
User creation for gdm was changed, now it starts systemd user
services.
This causes issues for OTD and potentially other services, as
gdm-greeter user starts an OTD process creating a named pipe in /tmp
that acts as a lock file. When a user logs in, they also start a process
which exits with "Daemon is already running" and the gdm-greeter started
process exits.
Applying upstream patches that improve cleaning up the "lock file"
doesn't fix this issue, probably because there's not enough time between
stopping the first and starting the second process.

Fixes https://github.com/NixOS/nixpkgs/issues/469340.

(cherry picked from commit 91d4a15a6b5a6058a2a77f5193f0afde2d373db3)
---
 nixos/modules/hardware/opentabletdriver.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/modules/hardware/opentabletdriver.nix b/nixos/modules/hardware/opentabletdriver.nix
index 592c2575e9a4..01d15244992f 100644
--- a/nixos/modules/hardware/opentabletdriver.nix
+++ b/nixos/modules/hardware/opentabletdriver.nix
@@ -60,6 +60,12 @@ in
 
       serviceConfig = {
         Type = "simple";
+        # workaround for https://github.com/NixOS/nixpkgs/issues/469340
+        ExecStartPre = pkgs.writeShellScript "disable-for-gdm-greeter" ''
+          if [[ "$USER" = "gdm-greeter"* ]]; then
+            exit 1
+          fi
+        '';
         ExecStart = lib.getExe' cfg.package "otd-daemon";
         Restart = "on-failure";
       };
