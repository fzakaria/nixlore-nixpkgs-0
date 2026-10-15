From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/manticore: Add package option
Date: Thu, 15 Oct 2026 08:44:58 +0000
Message-ID: <574358.patch.58b4c115867f@nixpkgs.nixlore.dev>
In-Reply-To: <574358@nixpkgs.nixlore.dev>
References: <574358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574358/commits/58b4c115867f30139461b407d7e837c2578b3ea4
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/search/manticore.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/search/manticore.nix b/nixos/modules/services/search/manticore.nix
index fbe12bab3e44..1080407e7959 100644
--- a/nixos/modules/services/search/manticore.nix
+++ b/nixos/modules/services/search/manticore.nix
@@ -41,6 +41,8 @@ in
 
       enable = lib.mkEnableOption "Manticoresearch";
 
+      package = lib.mkPackageOption pkgs "manticoresearch" { };
+
       settings = lib.mkOption {
         default = {
           searchd = {
@@ -86,18 +88,18 @@ in
   config = lib.mkIf cfg.enable {
 
     systemd = {
-      packages = [ pkgs.manticoresearch ];
+      packages = [ cfg.package ];
       services.manticore = {
         wantedBy = [ "multi-user.target" ];
         after = [ "network.target" ];
         serviceConfig = {
           ExecStart = [
             ""
-            "${pkgs.manticoresearch}/bin/searchd --config ${configFile}"
+            "${cfg.package}/bin/searchd --config ${configFile}"
           ];
           ExecStop = [
             ""
-            "${pkgs.manticoresearch}/bin/searchd --config ${configFile} --stopwait"
+            "${cfg.package}/bin/searchd --config ${configFile} --stopwait"
           ];
           ExecStartPre = [ "" ];
           DynamicUser = true;
