From: "ash" <x-hv2j5m@keysmash.solutions>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/man-db: Use `-q` option to decrease verbosity
Date: Fri, 05 Dec 2025 21:39:39 +0000
Message-ID: <468229.patch.69c73c047e51@nixpkgs.nixlore.dev>
In-Reply-To: <468229@nixpkgs.nixlore.dev>
References: <468229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468229/commits/69c73c047e51b030d6ecde72d051d1e8e47243cd
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also reverts commit 87d614441d51da42d4d7102155e4535c64f8c1df
("nixos/documentation: silence man-db cache warnings").
---
 nixos/modules/misc/man-db.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/misc/man-db.nix b/nixos/modules/misc/man-db.nix
index 50ae6d790789..bb5a412dc7e0 100644
--- a/nixos/modules/misc/man-db.nix
+++ b/nixos/modules/misc/man-db.nix
@@ -86,7 +86,7 @@ in
             }
             ''
               echo "MANDB_MAP ${cfg.manualPages}/share/man $out" > man.conf
-              mandb -C man.conf -psc >/dev/null 2>&1
+              mandb -C man.conf -pscq
             '';
       in
       ''
