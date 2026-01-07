From: "Raheem Idowu" <abdurraheemidowu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ly: fix brightness default commands
Date: Wed, 07 Jan 2026 14:20:41 +0000
Message-ID: <477749.patch.2bf9652389b7@nixpkgs.nixlore.dev>
In-Reply-To: <477749@nixpkgs.nixlore.dev>
References: <477749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477749/commits/2bf9652389b791d0423cad761e66066deaed754f
X-GitHub-Login: R4H33M
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ensures brightness can be changed in ly by default
---
 nixos/modules/services/display-managers/ly.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/display-managers/ly.nix b/nixos/modules/services/display-managers/ly.nix
index d9505c440a43..368a067a4d9a 100644
--- a/nixos/modules/services/display-managers/ly.nix
+++ b/nixos/modules/services/display-managers/ly.nix
@@ -45,6 +45,8 @@ let
     xauth_cmd = lib.optionalString xcfg.enable "${pkgs.xorg.xauth}/bin/xauth";
     x_cmd = lib.optionalString xcfg.enable xserverWrapper;
     setup_cmd = dmcfg.sessionData.wrapper;
+    brightness_up_cmd = "${lib.getExe pkgs.brightnessctl} -q -n s +10%";
+    brightness_down_cmd = "${lib.getExe pkgs.brightnessctl} -q -n s 10%-";
   };
 
   finalConfig = defaultConfig // cfg.settings;
