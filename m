From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fetchPnpmDeps: fix changed hashes due to sqlite bump by reverting to old format
Date: Thu, 29 Oct 2026 16:40:40 +0000
Message-ID: <580585.patch.52a468dfd6ba@nixpkgs.nixlore.dev>
In-Reply-To: <580585@nixpkgs.nixlore.dev>
References: <580585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580585/commits/52a468dfd6baa10b547ccec704a2682f7063aadd
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 29ee10df315af79c26065b836197a2142a485ab5)
---
 pkgs/build-support/node/fetch-pnpm-deps/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/build-support/node/fetch-pnpm-deps/default.nix b/pkgs/build-support/node/fetch-pnpm-deps/default.nix
index c35be84fa0a7..7a2a4ad5c0ad 100644
--- a/pkgs/build-support/node/fetch-pnpm-deps/default.nix
+++ b/pkgs/build-support/node/fetch-pnpm-deps/default.nix
@@ -205,6 +205,13 @@ in
                 if [[ ${toString fetcherVersion} -ge 4 ]]; then
                   sqlite3 "$storePath/v11/index.db" .dump > "$storePath/v11/index.db.sql"
                   rm "$storePath/v11/index.db"
+                  ${lib.optionalString (lib.versionAtLeast sqlite.version "3.53.0") ''
+                    # SQLite 3.53.0 refactored code around the dump generation, that changed
+                    # BLOB data type representations from `X'...'` to `x'...'`, breaking existing hashes.
+                    # This change was made in http://github.com/sqlite/sqlite/commit/d2424338b05f2766034f91c03009c8f0d78bc937
+                    # and the following command reverts the dump to the old format:
+                    sed -i "s/,x'/,X'/g" "$storePath/v11/index.db.sql"
+                  ''}
                 fi
               fi
 
