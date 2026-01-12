From: "Shaw Vrana" <shaw@vranix.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sabnzbd: set host and host port at startup
Date: Mon, 12 Jan 2026 22:50:45 +0000
Message-ID: <479514.patch.f9f6496ab13c@nixpkgs.nixlore.dev>
In-Reply-To: <479514@nixpkgs.nixlore.dev>
References: <479514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479514/commits/f9f6496ab13cffc5c8609d36b09a4c1618c148c6
X-GitHub-Login: svrana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

host settings in sabnzbd.ini are not honored
---
 nixos/modules/services/networking/sabnzbd/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/sabnzbd/default.nix b/nixos/modules/services/networking/sabnzbd/default.nix
index e44053344ac3..c0211b68d84d 100644
--- a/nixos/modules/services/networking/sabnzbd/default.nix
+++ b/nixos/modules/services/networking/sabnzbd/default.nix
@@ -513,6 +513,8 @@ in
         files =
           (lib.optional cfg.allowConfigWrite sabnzbdIniPath) ++ [ publicSettingsIni ] ++ cfg.secretFiles;
         iniPathQuoted = lib.escapeShellArg sabnzbdIniPath;
+        host = cfg.settings.misc.host;
+        port = toString cfg.settings.misc.port;
       in
       {
         description = "sabnzbd server";
@@ -524,7 +526,7 @@ in
           User = cfg.user;
           Group = cfg.group;
           StateDirectory = cfg.stateDir;
-          ExecStart = "${lib.getExe cfg.package} -d -f ${iniPathQuoted}";
+          ExecStart = "${lib.getExe cfg.package} -d -f ${iniPathQuoted} -s ${host}:${port}";
         };
         preStart = ''
           set -euo pipefail
