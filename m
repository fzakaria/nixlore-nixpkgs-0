From: "Robin Appelman" <robin@icewind.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/szurubooru: set permissions on generated config file
Date: Tue, 22 Jul 2025 17:56:46 +0000
Message-ID: <427525.patch.2857ca68777b@nixpkgs.nixlore.dev>
In-Reply-To: <427525@nixpkgs.nixlore.dev>
References: <427525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427525/commits/2857ca68777ba9a404a30e2fc5d80a5724b081fb
X-GitHub-Login: icewind1991
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/szurubooru.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/web-apps/szurubooru.nix b/nixos/modules/services/web-apps/szurubooru.nix
index e688690d3c0f..fe23b3d24259 100644
--- a/nixos/modules/services/web-apps/szurubooru.nix
+++ b/nixos/modules/services/web-apps/szurubooru.nix
@@ -306,6 +306,7 @@ in
           ''}
           install -m0640 ${cfg.server.package.src}/config.yaml.dist ${cfg.dataDir}/config.yaml.dist
           envsubst -i ${configFile} -o ${cfg.dataDir}/config.yaml
+          chmod 0640 config.yaml
           sed 's|script_location = |script_location = ${cfg.server.package.src}/|' ${cfg.server.package.src}/alembic.ini > ${cfg.dataDir}/alembic.ini
           alembic upgrade head
           waitress-serve --port ${toString cfg.server.port} --threads ${toString cfg.server.threads} szurubooru.facade:app
