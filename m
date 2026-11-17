From: "NullCube" <nullcub3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] nixos/pelican-panel: add assertion for postgresql
Date: Tue, 17 Nov 2026 11:35:06 +0000
Message-ID: <589472.patch.ac47a2ef1828@nixpkgs.nixlore.dev>
In-Reply-To: <589472@nixpkgs.nixlore.dev>
References: <589472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589472/commits/ac47a2ef18287b84c2de63d1c05d66debc256fe1
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/pelican-panel.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/nixos/modules/services/misc/pelican-panel.nix b/nixos/modules/services/misc/pelican-panel.nix
index 2579fe4002fa..3e16e6233898 100644
--- a/nixos/modules/services/misc/pelican-panel.nix
+++ b/nixos/modules/services/misc/pelican-panel.nix
@@ -208,6 +208,15 @@ in
         assertion = (cfg.domain == null || match "https?://.*" cfg.domain != null);
         message = "`services.pelican-panel.domain` must be `null` or a valid URL";
       }
+      {
+        assertion =
+          !(
+            cfg.database.type == "pgsql"
+            && (mergedConfig.DB_USERNAME != mergedConfig.DB_DATABASE)
+            && cfg.database.createLocally
+          );
+        message = "`services.pelican-panel.environment.DB_USERNAME` must match `services.pelican-panel.environment.DB_DATABASE` when using postgresql locally";
+      }
     ];
 
     users = {
