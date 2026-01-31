From: "villor" <villor94@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/grafana: wait for `network-online.target`
Date: Sat, 31 Jan 2026 14:43:28 +0000
Message-ID: <485643.patch.7745632f2ff3@nixpkgs.nixlore.dev>
In-Reply-To: <485643@nixpkgs.nixlore.dev>
References: <485643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485643/commits/7745632f2ff377d7c992bfafb799d3362a829077
X-GitHub-Login: villor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Grafana service fails to start if the network is not up. The current
reliance on `network.target` is insufficient and may cause failure to
start during boot. `network-online.target` is a better choice.

See: https://www.freedesktop.org/wiki/Software/systemd/NetworkTarget/
---
 nixos/modules/services/monitoring/grafana.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/grafana.nix b/nixos/modules/services/monitoring/grafana.nix
index 4b30eac4bdfb..6f4f173a229f 100644
--- a/nixos/modules/services/monitoring/grafana.nix
+++ b/nixos/modules/services/monitoring/grafana.nix
@@ -2059,8 +2059,9 @@ in
     systemd.services.grafana = {
       description = "Grafana Service Daemon";
       wantedBy = [ "multi-user.target" ];
+      wants = [ "network-online.target" ];
       after = [
-        "network.target"
+        "network-online.target"
       ]
       ++ lib.optional usePostgresql "postgresql.target"
       ++ lib.optional useMysql "mysql.service";
