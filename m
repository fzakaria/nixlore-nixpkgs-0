From: "Jack Wilsdon" <jack@wilsdon.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/grafana: fix openssl command
Date: Mon, 23 Feb 2026 20:54:20 +0000
Message-ID: <493440.patch.c6661c43ef8d@nixpkgs.nixlore.dev>
In-Reply-To: <493440@nixpkgs.nixlore.dev>
References: <493440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493440/commits/c6661c43ef8ded63985b708bc71a4e9ebe885b4b
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/grafana.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/grafana.nix b/nixos/modules/services/monitoring/grafana.nix
index 9f458792c34b..4852d23c13c5 100644
--- a/nixos/modules/services/monitoring/grafana.nix
+++ b/nixos/modules/services/monitoring/grafana.nix
@@ -877,7 +877,7 @@ in
             secret_key = mkOption {
               description = ''
                 Secret key used for signing data source settings like secrets and passwords.
-                Set this to a unique, random string in production, generated for example by running `openssl rand -hex 32`.
+                Set this to a unique, random string in production, generated for example by running `openssl rand -hex 16`.
 
                 If you change this later you will need to update data source settings to re-encode them.
 
