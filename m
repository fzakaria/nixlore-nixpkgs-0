From: "andre4ik3" <andre4ik3@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/systemd: specify KEYMAP_DIRECTORIES and LOCALE_DIRECTORY
Date: Mon, 22 Sep 2025 05:34:15 +0000
Message-ID: <445146.patch.9463c5c8dd2b@nixpkgs.nixlore.dev>
In-Reply-To: <445146@nixpkgs.nixlore.dev>
References: <445146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445146/commits/9463c5c8dd2b355705fcf573941921f02808bb46
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/systemd.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 4b7bb1271392..a89eed72b968 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -600,6 +600,12 @@ in
 
     environment.systemPackages = [ cfg.package ];
 
+    environment.variables = {
+      SYSTEMD_XKB_DIRECTORY = "/etc/X11/xkb";
+      SYSTEMD_KEYMAP_DIRECTORIES = "/etc/kbd/keymaps";
+      SYSTEMD_LOCALE_DIRECTORY = "/run/current-system/sw/lib/locale";
+    };
+
     environment.etc =
       let
         # generate contents for /etc/systemd/${dir} from attrset of links and packages
