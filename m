From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/17] nixos/pdns: replace bash wrapper in `ExecStartPre`
Date: Mon, 19 Jan 2026 14:25:17 +0000
Message-ID: <481640.patch.74190941ea8c@nixpkgs.nixlore.dev>
In-Reply-To: <481640@nixpkgs.nixlore.dev>
References: <481640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481640/commits/74190941ea8c2328ca57472532d4b11b578783e0
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/powerdns.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/networking/powerdns.nix b/nixos/modules/services/networking/powerdns.nix
index 0df9b1f38f6d..16a8f8444fea 100644
--- a/nixos/modules/services/networking/powerdns.nix
+++ b/nixos/modules/services/networking/powerdns.nix
@@ -59,12 +59,10 @@ in
 
       serviceConfig = {
         EnvironmentFile = lib.optional (cfg.secretFile != null) cfg.secretFile;
-        ExecStartPre = lib.optional (cfg.secretFile != null) (
-          pkgs.writeShellScript "pdns-pre-start" ''
-            umask 077
-            ${pkgs.envsubst}/bin/envsubst -i "${configDir}/pdns.conf" > ${finalConfigDir}/pdns.conf
-          ''
-        );
+        RuntimeDirectoryMode = "0700";
+        ExecStartPre = lib.optional (
+          cfg.secretFile != null
+        ) "${pkgs.envsubst}/bin/envsubst -i '${configDir}/pdns.conf' -o '${finalConfigDir}/pdns.conf'";
         ExecStart = [
           ""
           "${pkgs.pdns}/bin/pdns_server --config-dir=${finalConfigDir} --guardian=no --daemon=no --disable-syslog --log-timestamp=no --write-pid=no"
