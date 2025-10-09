From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] nixos/ente: move dir creation out of start script
Date: Thu, 09 Oct 2025 10:01:54 +0000
Message-ID: <450232.patch.31d1f5291a8b@nixpkgs.nixlore.dev>
In-Reply-To: <450232@nixpkgs.nixlore.dev>
References: <450232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450232/commits/31d1f5291a8bbf0b464f99a5ad11c30fd1e08852
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/ente.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/ente.nix b/nixos/modules/services/web-apps/ente.nix
index 0eda31d834a6..87600b2f0a01 100644
--- a/nixos/modules/services/web-apps/ente.nix
+++ b/nixos/modules/services/web-apps/ente.nix
@@ -209,7 +209,6 @@ in
           ${utils.genJqSecretsReplacementSnippet cfgApi.settings "/run/ente/local.yaml"}
 
           # Setup paths
-          mkdir -p ${dataDir}/configurations
           ln -sTf /run/ente/local.yaml ${dataDir}/configurations/local.yaml
         '';
 
@@ -259,7 +258,10 @@ in
           Group = cfgApi.group;
 
           SyslogIdentifier = "ente";
-          StateDirectory = "ente";
+          StateDirectory = [
+            (baseNameOf dataDir)
+            "${baseNameOf dataDir}/configurations"
+          ];
           WorkingDirectory = dataDir;
           RuntimeDirectory = "ente";
         };
