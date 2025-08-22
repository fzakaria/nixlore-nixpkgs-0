From: "Dmitry Moskowski" <me@corpix.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frigate: add configureNginx option
Date: Fri, 22 Aug 2025 19:27:34 +0000
Message-ID: <435960.patch.1e9230853463@nixpkgs.nixlore.dev>
In-Reply-To: <435960@nixpkgs.nixlore.dev>
References: <435960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435960/commits/1e923085346302641a0257393fd2833c67edf7f8
X-GitHub-Login: corpix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/video/frigate.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/video/frigate.nix b/nixos/modules/services/video/frigate.nix
index c63f3df3c063..580c5c8bf9eb 100644
--- a/nixos/modules/services/video/frigate.nix
+++ b/nixos/modules/services/video/frigate.nix
@@ -157,6 +157,15 @@ in
 
     package = mkPackageOption pkgs "frigate" { };
 
+    configureNginx = mkOption {
+      description = ''
+        Configure Nginx as a reverse proxy for Frigate.
+        Note that this makes some assumptions on your setup and loads additional modules.
+      '';
+      type = types.bool;
+      default = true;
+    };
+
     hostname = mkOption {
       type = str;
       example = "frigate.exampe.com";
@@ -257,7 +266,7 @@ in
   };
 
   config = mkIf cfg.enable {
-    services.nginx = {
+    services.nginx = mkIf cfg.configureNginx {
       enable = true;
       additionalModules = with pkgs.nginxModules; [
         develkit
