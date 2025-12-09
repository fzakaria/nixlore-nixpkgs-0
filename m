From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/scrutiny: conform to shellcheck
Date: Tue, 09 Dec 2025 06:47:21 +0000
Message-ID: <469204.patch.c7a0524379ec@nixpkgs.nixlore.dev>
In-Reply-To: <469204@nixpkgs.nixlore.dev>
References: <469204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469204/commits/c7a0524379ec4a46a964edcae622897a45536aa6
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/scrutiny.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/scrutiny.nix b/nixos/modules/services/monitoring/scrutiny.nix
index c4212b4d7bd4..f2f494fb25e2 100644
--- a/nixos/modules/services/monitoring/scrutiny.nix
+++ b/nixos/modules/services/monitoring/scrutiny.nix
@@ -205,6 +205,7 @@ in
 
       systemd.services.scrutiny = {
         description = "Hard Drive S.M.A.R.T Monitoring, Historical Trends & Real World Failure Thresholds";
+        enableStrictShellChecks = true;
         wantedBy = [ "multi-user.target" ];
         after = [ "network.target" ] ++ lib.optional cfg.influxdb.enable "influxdb2.service";
         wants = lib.optional cfg.influxdb.enable "influxdb2.service";
@@ -217,7 +218,7 @@ in
           ${genJqSecretsReplacementSnippet cfg.settings "/run/scrutiny/config.yaml"}
         '';
         postStart = ''
-          for i in $(seq 300); do
+          for _ in $(seq 300); do
               if "${lib.getExe pkgs.curl}" --fail --silent --head "http://${cfg.settings.web.listen.host}:${toString cfg.settings.web.listen.port}" >/dev/null; then
                   echo "Scrutiny is ready (port is open)"
                   exit 0
@@ -251,6 +252,7 @@ in
       systemd = {
         services.scrutiny-collector = {
           description = "Scrutiny Collector Service";
+          enableStrictShellChecks = true;
           after = lib.optional cfg.enable "scrutiny.service";
           wants = lib.optional cfg.enable "scrutiny.service";
           environment = {
