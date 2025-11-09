From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] nixos/qtile: enable gnome keyring by default
Date: Sun, 09 Nov 2025 07:54:02 +0000
Message-ID: <459995.patch.159a5ae316da@nixpkgs.nixlore.dev>
In-Reply-To: <459995@nixpkgs.nixlore.dev>
References: <459995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459995/commits/159a5ae316da139ba84e0d2e39623d1ba9e5f015
X-GitHub-Login: val-mzn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/window-managers/qtile.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/x11/window-managers/qtile.nix b/nixos/modules/services/x11/window-managers/qtile.nix
index f1a633c26b24..9af62649c542 100644
--- a/nixos/modules/services/x11/window-managers/qtile.nix
+++ b/nixos/modules/services/x11/window-managers/qtile.nix
@@ -68,7 +68,11 @@ in
       xserver.windowManager.qtile.finalPackage = cfg.package.override {
         extraPackages = cfg.extraPackages cfg.package.pythonModule.pkgs;
       };
+
       displayManager.sessionPackages = [ cfg.finalPackage ];
+
+      # Recommended by upstream for libqtile/widget/imapwidget.py
+      gnome.gnome-keyring.enable = lib.mkDefault true;
     };
 
     environment = {
