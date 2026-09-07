From: "Lin Xianyi" <iynaix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/noctalia-greeter: support services.displayManager.defaultSession
Date: Mon, 07 Sep 2026 02:33:24 +0000
Message-ID: <560749.patch.ad0260f38909@nixpkgs.nixlore.dev>
In-Reply-To: <560749@nixpkgs.nixlore.dev>
References: <560749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560749/commits/ad0260f3890976460e317f352b97a3ed98c7a59d
X-GitHub-Login: iynaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/display-managers/noctalia-greeter.nix   | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/display-managers/noctalia-greeter.nix b/nixos/modules/services/display-managers/noctalia-greeter.nix
index dd188ee866f4..e3af52a6486a 100644
--- a/nixos/modules/services/display-managers/noctalia-greeter.nix
+++ b/nixos/modules/services/display-managers/noctalia-greeter.nix
@@ -93,9 +93,15 @@ in
         }
       ];
 
-      services.displayManager.noctalia-greeter.settings.cursor = mkIf (cfg.cursorTheme.package != null) {
-        theme = mkDefault cfg.cursorTheme.name;
-        path = mkDefault "${cfg.cursorTheme.package}/share/icons";
+      services.displayManager.noctalia-greeter.settings = {
+        session.default = mkIf (config.services.displayManager.defaultSession != null) (
+          mkDefault config.services.displayManager.defaultSession
+        );
+
+        cursor = mkIf (cfg.cursorTheme.package != null) {
+          theme = mkDefault cfg.cursorTheme.name;
+          path = mkDefault "${cfg.cursorTheme.package}/share/icons";
+        };
       };
 
       environment.systemPackages = [ cfg.package ];
