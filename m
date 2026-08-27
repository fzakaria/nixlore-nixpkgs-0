From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/foot: don't write settings if empty
Date: Thu, 27 Aug 2026 01:10:07 +0000
Message-ID: <556881.patch.f9124b9ac474@nixpkgs.nixlore.dev>
In-Reply-To: <556881@nixpkgs.nixlore.dev>
References: <556881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556881/commits/f9124b9ac47437123c55e3469f46a963f4467e97
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/foot/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/programs/foot/default.nix b/nixos/modules/programs/foot/default.nix
index b9a0da3113d0..85ddc39dec0f 100644
--- a/nixos/modules/programs/foot/default.nix
+++ b/nixos/modules/programs/foot/default.nix
@@ -78,7 +78,9 @@ in
     environment = lib.mkMerge [
       {
         systemPackages = [ cfg.package ];
-        etc."xdg/foot/foot.ini".source = settingsFormat.generate "foot.ini" cfg.settings;
+        etc."xdg/foot/foot.ini" = lib.mkIf (cfg.settings != { }) {
+          source = settingsFormat.generate "foot.ini" cfg.settings;
+        };
       }
       (lib.mkIf cfg.xdg.serverAutostart {
         etc."xdg/autostart/foot-server.desktop".source =
