From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tests/pnpm: regenerate hash for pnpm-fixup-state-db
Date: Fri, 30 Oct 2026 01:27:47 +0000
Message-ID: <580769.patch.b7f3d4db0e1a@nixpkgs.nixlore.dev>
In-Reply-To: <580769@nixpkgs.nixlore.dev>
References: <580769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580769/commits/b7f3d4db0e1aff01b4880e7c8c967b0192281b01
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SQLite update changed the format of the raw DB (which this test uses)
and also the dump format. Supported `fetcherVersion`s in `fetchPnpmDeps`
no longer rely on the raw DB file being stable, so it's fine to update this hash.

(cherry picked from commit 0bcf0134e14c2907e8aa303506f7c123d558a26a)
Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/test/pnpm/pnpm-fixup-state-db/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/test/pnpm/pnpm-fixup-state-db/default.nix b/pkgs/test/pnpm/pnpm-fixup-state-db/default.nix
index f4c47ae00efa..2dd5de8c3faf 100644
--- a/pkgs/test/pnpm/pnpm-fixup-state-db/default.nix
+++ b/pkgs/test/pnpm/pnpm-fixup-state-db/default.nix
@@ -19,5 +19,5 @@ testers.runCommand {
     cp ./store/index.db $out
   '';
 
-  hash = "sha256-tjpKgdMvDcs0X65PENIsiHELYPzVupEH3jS4PyLsF40=";
+  hash = "sha256-BgIrbZRsJQJP8pEpCUsz7193zYW5eje0kE5jMgaSbw8=";
 }
