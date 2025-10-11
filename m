From: "sweenu" <contact@sweenu.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/windmill: add a package option
Date: Sat, 11 Oct 2025 12:39:29 +0000
Message-ID: <450986.patch.527080672c5a@nixpkgs.nixlore.dev>
In-Reply-To: <450986@nixpkgs.nixlore.dev>
References: <450986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450986/commits/527080672c5aa1c2e3577731e53d8a819824ec46
X-GitHub-Login: sweenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/windmill.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/windmill.nix b/nixos/modules/services/web-apps/windmill.nix
index e4aa0bf0ec77..ee337acd5ed1 100644
--- a/nixos/modules/services/web-apps/windmill.nix
+++ b/nixos/modules/services/web-apps/windmill.nix
@@ -12,6 +12,8 @@ in
   options.services.windmill = {
     enable = lib.mkEnableOption "windmill service";
 
+    package = lib.mkPackageOption pkgs "windmill" { };
+
     serverPort = lib.mkOption {
       type = lib.types.port;
       default = 8001;
@@ -132,7 +134,7 @@ in
           DynamicUser = true;
           # using the same user to simplify db connection
           User = cfg.database.user;
-          ExecStart = "${pkgs.windmill}/bin/windmill";
+          ExecStart = lib.getExe cfg.package;
           Restart = "always";
         }
         // lib.optionalAttrs useUrlPath {
