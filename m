From: "Merrkry" <merrkry@tsubasa.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/input-method: add missing librsvg for fcitx5
Date: Sun, 12 Oct 2025 08:29:22 +0000
Message-ID: <451267.patch.2dc87f2b09bf@nixpkgs.nixlore.dev>
In-Reply-To: <451267@nixpkgs.nixlore.dev>
References: <451267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451267/commits/2dc87f2b09bf8b9ea6f47b91d5a70cbcd2313734
X-GitHub-Login: merrkry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/i18n/input-method/fcitx5.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/i18n/input-method/fcitx5.nix b/nixos/modules/i18n/input-method/fcitx5.nix
index 81e65517f515..81af205596af 100644
--- a/nixos/modules/i18n/input-method/fcitx5.nix
+++ b/nixos/modules/i18n/input-method/fcitx5.nix
@@ -149,5 +149,8 @@ in
     environment.sessionVariables = lib.mkIf cfg.ignoreUserConfig {
       SKIP_FCITX_USER_PATH = "1";
     };
+
+    # required by svg themes
+    programs.gdk-pixbuf.modulePackages = [ pkgs.librsvg ];
   };
 }
