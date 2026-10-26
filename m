From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/immich: don't make machine-learning require postgresql
Date: Mon, 26 Oct 2026 05:22:27 +0000
Message-ID: <579091.patch.3be169303274@nixpkgs.nixlore.dev>
In-Reply-To: <579091@nixpkgs.nixlore.dev>
References: <579091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579091/commits/3be16930327492ad1f000e5daa73a8f369c607fb
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The machine-learning service is a stateless inference HTTP server and
never connects to the database. Requiring postgresql.target means any
PostgreSQL stop (maintenance, upgrade) also stops machine-learning, and
since it exits cleanly, Restart=on-failure never brings it back when
PostgreSQL returns. Smart search then fails with ECONNREFUSED on :3003
until the service is restarted by hand.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 nixos/modules/services/web-apps/immich.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
index 933c8b1682cb..3c27ce1603c9 100644
--- a/nixos/modules/services/web-apps/immich.nix
+++ b/nixos/modules/services/web-apps/immich.nix
@@ -455,8 +455,7 @@ in
 
     systemd.services.immich-machine-learning = mkIf cfg.machine-learning.enable {
       description = "immich machine learning";
-      requires = lib.mkIf cfg.database.enable [ "postgresql.target" ];
-      after = [ "network.target" ] ++ lib.optionals cfg.database.enable [ "postgresql.target" ];
+      after = [ "network.target" ];
       wantedBy = [ "multi-user.target" ];
       inherit (cfg.machine-learning) environment;
       serviceConfig = commonServiceConfig // {
