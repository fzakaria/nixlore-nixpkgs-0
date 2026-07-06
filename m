From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] tests/pnpm: regenerate hash for pnpm-fixup-state-db
Date: Mon, 06 Jul 2026 09:34:28 +0000
Message-ID: <538919.patch.0bcf0134e14c@nixpkgs.nixlore.dev>
In-Reply-To: <538919@nixpkgs.nixlore.dev>
References: <538919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538919/commits/0bcf0134e14c2907e8aa303506f7c123d558a26a
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SQLite update changed the format of the raw DB (which this test uses)
and also the dump format. Supported `fetcherVersion`s in `fetchPnpmDeps`
no longer rely on the raw DB file being stable, so it's fine to update this hash.
---
 pkgs/test/pnpm/pnpm-fixup-state-db/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/test/pnpm/pnpm-fixup-state-db/default.nix b/pkgs/test/pnpm/pnpm-fixup-state-db/default.nix
index f4c47ae00efa..a9f59e3c05ee 100644
--- a/pkgs/test/pnpm/pnpm-fixup-state-db/default.nix
+++ b/pkgs/test/pnpm/pnpm-fixup-state-db/default.nix
@@ -19,5 +19,5 @@ testers.runCommand {
     cp ./store/index.db $out
   '';
 
-  hash = "sha256-tjpKgdMvDcs0X65PENIsiHELYPzVupEH3jS4PyLsF40=";
+  hash = "sha256-P3PDQAziwUxl2pfYV+QyPVwNpq90Jg46bawTvrT0NOQ=";
 }
