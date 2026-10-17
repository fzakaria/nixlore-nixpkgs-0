From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/manticore: Add package option
Date: Sat, 17 Oct 2026 10:30:53 +0000
Message-ID: <575204.patch.c3d47667acb2@nixpkgs.nixlore.dev>
In-Reply-To: <575204@nixpkgs.nixlore.dev>
References: <575204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575204/commits/c3d47667acb2002fff99e9ece9cb025544ca66a6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 58b4c115867f30139461b407d7e837c2578b3ea4)
---
 nixos/modules/services/search/manticore.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/search/manticore.nix b/nixos/modules/services/search/manticore.nix
index 58814cc91b45..1598f2968f6d 100644
--- a/nixos/modules/services/search/manticore.nix
+++ b/nixos/modules/services/search/manticore.nix
@@ -45,6 +45,8 @@ in
 
       enable = lib.mkEnableOption "Manticoresearch";
 
+      package = lib.mkPackageOption pkgs "manticoresearch" { };
+
       settings = lib.mkOption {
         default = {
           searchd = {
@@ -90,18 +92,18 @@ in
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
