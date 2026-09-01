From: "nixith" <rwstauffer72@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/vellum: allow empty settings fixes the restartTriggers to not crash when settings is not defined via the nixos module
Date: Tue, 01 Sep 2026 22:02:46 +0000
Message-ID: <558925.patch.e55d739c97d9@nixpkgs.nixlore.dev>
In-Reply-To: <558925@nixpkgs.nixlore.dev>
References: <558925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558925/commits/e55d739c97d99ff68a1dda1fc0489dce59f10484
X-GitHub-Login: nixith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/vellum.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/programs/vellum.nix b/nixos/modules/programs/vellum.nix
index 9c8e045213b0..c41df6297497 100644
--- a/nixos/modules/programs/vellum.nix
+++ b/nixos/modules/programs/vellum.nix
@@ -67,7 +67,9 @@ in
       after = [ "graphical-session.target" ];
       partOf = [ "graphical-session.target" ];
       wantedBy = [ "graphical-session.target" ];
-      restartTriggers = [ config.environment.etc."xdg/vellum/config.toml".source ];
+      restartTriggers = [
+        "/etc/xdg/vellum/config.toml"
+      ];
       serviceConfig = {
         ExecStart = "${getExe cfg.package} ${cfg.extraOptions}";
         Restart = "on-failure";
