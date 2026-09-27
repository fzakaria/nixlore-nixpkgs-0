From: =?utf-8?q?Marcell_T=C3=B3th?= <elfenermarcell@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ly: add default session_log setting back
Date: Sun, 27 Sep 2026 14:54:36 +0000
Message-ID: <567529.patch.220c688388ad@nixpkgs.nixlore.dev>
In-Reply-To: <567529@nixpkgs.nixlore.dev>
References: <567529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567529/commits/220c688388ad290c1b357d8190b3bed5b59cabef
X-GitHub-Login: elfenermarcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the issue of ly putting its ly-session.log straight into your
home directory. This is just 84e16a5d85be91c9bb6031132262ed23e202cd56
(which was reverted) again, since the upstream bug
(https://codeberg.org/fairyglade/ly/issues/896) has been fixed.
---
 nixos/modules/services/display-managers/ly.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/display-managers/ly.nix b/nixos/modules/services/display-managers/ly.nix
index c2cecc1d239c..4d327ff07e41 100644
--- a/nixos/modules/services/display-managers/ly.nix
+++ b/nixos/modules/services/display-managers/ly.nix
@@ -49,6 +49,7 @@ let
     setup_cmd = dmcfg.sessionData.wrapper;
     brightness_up_cmd = "${lib.getExe pkgs.brightnessctl} -q -n s +10%";
     brightness_down_cmd = "${lib.getExe pkgs.brightnessctl} -q -n s 10%-";
+    session_log = ".local/state/ly-session.log";
   }
   // optionalAttrs dmcfg.autoLogin.enable {
     auto_login_service = "ly-autologin";
