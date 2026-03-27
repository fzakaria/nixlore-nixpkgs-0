From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/plasma-login-manager: set XDG_DATA_DIRS correctly
Date: Fri, 27 Mar 2026 11:59:04 +0000
Message-ID: <504074.patch.4be57b07f9a4@nixpkgs.nixlore.dev>
In-Reply-To: <504074@nixpkgs.nixlore.dev>
References: <504074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504074/commits/4be57b07f9a4e363bb8a72e9503fce6ecf1ce692
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should ensure all the sessions are found by both the daemon
and the greeter.
---
 .../services/display-managers/plasma-login-manager.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/nixos/modules/services/display-managers/plasma-login-manager.nix b/nixos/modules/services/display-managers/plasma-login-manager.nix
index 2101873bad93..8bfcfc37f4f7 100644
--- a/nixos/modules/services/display-managers/plasma-login-manager.nix
+++ b/nixos/modules/services/display-managers/plasma-login-manager.nix
@@ -65,6 +65,16 @@ in
       path = [ cfg.package ];
       wantedBy = [ "graphical.target" ];
       restartIfChanged = false;
+      environment.XDG_DATA_DIRS = lib.mkIf (
+        dmcfg.sessionPackages != [ ]
+      ) "${dmcfg.sessionData.desktops}/share";
+    };
+
+    systemd.user.services.plasma-login = {
+      overrideStrategy = "asDropin";
+      environment.XDG_DATA_DIRS = lib.mkIf (
+        dmcfg.sessionPackages != [ ]
+      ) "${dmcfg.sessionData.desktops}/share";
     };
 
     systemd.defaultUnit = "graphical.target";
