From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/szurubooru: fix potential world readable config
Date: Tue, 22 Jul 2025 17:56:47 +0000
Message-ID: <427525.patch.f095460d5256@nixpkgs.nixlore.dev>
In-Reply-To: <427525@nixpkgs.nixlore.dev>
References: <427525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427525/commits/f095460d52562d1686c34f91288f6ab4b6ecb93a
X-GitHub-Login: icewind1991
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/szurubooru.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/szurubooru.nix b/nixos/modules/services/web-apps/szurubooru.nix
index fe23b3d24259..5fd8776b9b98 100644
--- a/nixos/modules/services/web-apps/szurubooru.nix
+++ b/nixos/modules/services/web-apps/szurubooru.nix
@@ -305,8 +305,9 @@ in
             export SZURUBOORU_SMTP_PASS=$(<$CREDENTIALS_DIRECTORY/smtp)
           ''}
           install -m0640 ${cfg.server.package.src}/config.yaml.dist ${cfg.dataDir}/config.yaml.dist
+          touch ${cfg.dataDir}/config.yaml
+          chmod 0640 ${cfg.dataDir}/config.yaml
           envsubst -i ${configFile} -o ${cfg.dataDir}/config.yaml
-          chmod 0640 config.yaml
           sed 's|script_location = |script_location = ${cfg.server.package.src}/|' ${cfg.server.package.src}/alembic.ini > ${cfg.dataDir}/alembic.ini
           alembic upgrade head
           waitress-serve --port ${toString cfg.server.port} --threads ${toString cfg.server.threads} szurubooru.facade:app
