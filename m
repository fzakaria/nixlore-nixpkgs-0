From: "Lucie" <github@tweqx.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/mongodb: fix initialScript when dbpath exists and is empty
Date: Sun, 14 Sep 2025 21:34:50 +0000
Message-ID: <443005.patch.51c3144112b4@nixpkgs.nixlore.dev>
In-Reply-To: <443005@nixpkgs.nixlore.dev>
References: <443005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443005/commits/51c3144112b4b5d3817cc35dde0964abc1a3cf7f
X-GitHub-Login: lweqx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/mongodb.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/databases/mongodb.nix b/nixos/modules/services/databases/mongodb.nix
index 1eba6fdc60af..c9270d24d479 100644
--- a/nixos/modules/services/databases/mongodb.nix
+++ b/nixos/modules/services/databases/mongodb.nix
@@ -164,6 +164,8 @@ in
           rm ${cfg.dbpath}/mongod.lock || true
           if ! test -e ${cfg.dbpath}; then
               install -d -m0700 -o ${cfg.user} ${cfg.dbpath}
+          fi
+          if ! test -e ${cfg.dbpath}/storage.bson; then
               # See postStart!
               touch ${cfg.dbpath}/.first_startup
           fi
