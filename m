From: "Dima Ryskin" <8168970+aSapien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ly (nixos-module): use setup.sh script in setup_cmd
Date: Sat, 20 Jun 2026 22:29:41 +0000
Message-ID: <533752.patch.d3ed55e48e27@nixpkgs.nixlore.dev>
In-Reply-To: <533752@nixpkgs.nixlore.dev>
References: <533752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533752/commits/d3ed55e48e274eb3f92c8f7f87d97e54e0c9ea7c
X-GitHub-Login: aSapien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/display-managers/ly.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/display-managers/ly.nix b/nixos/modules/services/display-managers/ly.nix
index 7bc23926db36..19e2166809ec 100644
--- a/nixos/modules/services/display-managers/ly.nix
+++ b/nixos/modules/services/display-managers/ly.nix
@@ -46,7 +46,7 @@ let
     xsessions = "${dmcfg.sessionData.desktops}/share/xsessions";
     xauth_cmd = lib.optionalString xcfg.enable "${pkgs.xauth}/bin/xauth";
     x_cmd = lib.optionalString xcfg.enable xserverWrapper;
-    setup_cmd = dmcfg.sessionData.wrapper;
+    setup_cmd = "${ly}/etc/setup.sh";
     brightness_up_cmd = "${lib.getExe pkgs.brightnessctl} -q -n s +10%";
     brightness_down_cmd = "${lib.getExe pkgs.brightnessctl} -q -n s 10%-";
   }
