From: "Sylvester Roos" <sylvester@sylvesterroos.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/immich: pass DB port to psql during pgvector setup
Date: Sat, 17 Jan 2026 15:27:24 +0000
Message-ID: <481056.patch.134b526cacc1@nixpkgs.nixlore.dev>
In-Reply-To: <481056@nixpkgs.nixlore.dev>
References: <481056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481056/commits/134b526cacc18f434e9841cc1177d99b9b7d5c9f
X-GitHub-Login: sylvesterroos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The psql command used to run the pgvector/vectors setup SQL did not
specify a port, so it always connected to the default (5432).
---
 nixos/modules/services/web-apps/immich.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
index 3199c2475115..933c8b1682cb 100644
--- a/nixos/modules/services/web-apps/immich.nix
+++ b/nixos/modules/services/web-apps/immich.nix
@@ -358,7 +358,7 @@ in
         in
         [
           ''
-            ${lib.getExe' cfg.database.package "psql"} -d "${cfg.database.name}" -f "${sqlFile}"
+            ${lib.getExe' cfg.database.package "psql"} -p "${toString cfg.database.port}" -d "${cfg.database.name}" -f "${sqlFile}"
           ''
         ];
     };
