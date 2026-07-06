From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] fetchPnpmDeps: fix changed hashes due to sqlite bump by reverting to old format
Date: Mon, 06 Jul 2026 09:34:25 +0000
Message-ID: <538919.patch.29ee10df315a@nixpkgs.nixlore.dev>
In-Reply-To: <538919@nixpkgs.nixlore.dev>
References: <538919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538919/commits/29ee10df315af79c26065b836197a2142a485ab5
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/node/fetch-pnpm-deps/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/build-support/node/fetch-pnpm-deps/default.nix b/pkgs/build-support/node/fetch-pnpm-deps/default.nix
index 6fccc4a68e79..4305521667ca 100644
--- a/pkgs/build-support/node/fetch-pnpm-deps/default.nix
+++ b/pkgs/build-support/node/fetch-pnpm-deps/default.nix
@@ -167,6 +167,13 @@ in
               if [[ ${toString fetcherVersion} -ge 4 ]]; then
                 sqlite3 "$storePath/v11/index.db" .dump > "$storePath/v11/index.db.sql"
                 rm "$storePath/v11/index.db"
+                ${lib.optionalString (lib.versionAtLeast sqlite.version "3.53.0") ''
+                  # SQLite 3.53.0 refactored code around the dump generation, that changed
+                  # BLOB data type representations from `X'...'` to `x'...'`, breaking existing hashes.
+                  # This change was made in http://github.com/sqlite/sqlite/commit/d2424338b05f2766034f91c03009c8f0d78bc937
+                  # and the following command reverts the dump to the old format:
+                  sed -i "s/,x'/,X'/g" "$storePath/v11/index.db.sql"
+                ''}
               fi
             fi
 
