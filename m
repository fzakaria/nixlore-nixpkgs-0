From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/selfoss: set `Type=oneshot` for `selfoss-update.service`
Date: Wed, 02 Sep 2026 18:50:11 +0000
Message-ID: <559239.patch.70d5d0006dbb@nixpkgs.nixlore.dev>
In-Reply-To: <559239@nixpkgs.nixlore.dev>
References: <559239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559239/commits/70d5d0006dbb6ec151e45f8a3604d76d1c822997
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This ensures that `systemctl start` will block until the update is
finished, as is common for a lot of script-like units around nixpkgs.
In this case, it was particularly useful for the NixOS test in the
subsequent commit.
---
 nixos/modules/services/web-apps/selfoss.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/selfoss.nix b/nixos/modules/services/web-apps/selfoss.nix
index 30b40e4e21a3..2b8ab4663b84 100644
--- a/nixos/modules/services/web-apps/selfoss.nix
+++ b/nixos/modules/services/web-apps/selfoss.nix
@@ -236,6 +236,7 @@ in
 
     systemd.services.selfoss-update = {
       serviceConfig = {
+        Type = "oneshot";
         ExecStart = "${pkgs.php83}/bin/php ${dataDir}/cliupdate.php";
         StateDirectory = [ (baseNameOf dataDir) ];
         User = "${cfg.user}";
@@ -243,7 +244,6 @@ in
       startAt = "hourly";
       after = [ "selfoss-config.service" ];
       wantedBy = [ "multi-user.target" ];
-
     };
 
     services.nginx = mkIf cfg.nginx.enable {
