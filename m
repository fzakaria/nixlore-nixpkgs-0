From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] pg-dump-anon: drop
Date: Thu, 24 Sep 2026 09:44:21 +0000
Message-ID: <566457.patch.d06824dc1df8@nixpkgs.nixlore.dev>
In-Reply-To: <566457@nixpkgs.nixlore.dev>
References: <566457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566457/commits/d06824dc1df8957d3675a1c9e14a948d4b888ffa
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 doc/release-notes/rl-2611.section.md     |  2 +-
 pkgs/by-name/pg/pg-dump-anon/package.nix | 43 ------------------------
 pkgs/top-level/aliases.nix               |  1 +
 3 files changed, 2 insertions(+), 44 deletions(-)
 delete mode 100644 pkgs/by-name/pg/pg-dump-anon/package.nix

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index aa316b4d774b..dc951f2b0cc9 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -82,7 +82,7 @@
 
 - `jmtpfs` has been removed due to lack of maintenance and fuse3 support.
 
-- `postgresqlPackages.anonymizer` has been updated from 2.4.1 to 3.2.2. The extension must be dropped and recreated, and masking no longer runs as a superuser. See the [upgrade notes](https://postgresql-anonymizer.readthedocs.io/en/stable/UPGRADE/) for details.
+- `postgresqlPackages.anonymizer` has been updated from 2.4.1 to 3.2.2. The extension must be dropped and recreated, and masking no longer runs as a superuser. See the [upgrade notes](https://postgresql-anonymizer.readthedocs.io/en/stable/UPGRADE/) for details. `pg-dump-anon` has been removed as it was removed upstream. Use `pg_dump` with a masked role instead.
 
 - `landrun` was updated to `0.1.17`, which included breaking changes, reference the [breaking changes](https://github.com/Zouuup/landrun/releases/tag/v0.1.17) section in the `landrun` release notes.
 
diff --git a/pkgs/by-name/pg/pg-dump-anon/package.nix b/pkgs/by-name/pg/pg-dump-anon/package.nix
deleted file mode 100644
index bfbefb88d50d..000000000000
--- a/pkgs/by-name/pg/pg-dump-anon/package.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  fetchFromGitLab,
-  buildGoModule,
-  nixosTests,
-  postgresql,
-  makeWrapper,
-}:
-
-buildGoModule (finalAttrs: {
-  pname = "pg-dump-anon";
-  version = "2.4.1";
-
-  src = fetchFromGitLab {
-    owner = "dalibo";
-    repo = "postgresql_anonymizer";
-    tag = finalAttrs.version;
-    hash = "sha256-vAsKTkFx8HLKDdXIQt6fEF3l7EzzvcilGfqNtBa0AMM=";
-  };
-
-  sourceRoot = "${finalAttrs.src.name}/pg_dump_anon";
-
-  vendorHash = "sha256-CwU1zoIayxvfnGL9kPdummPJiV+ECfSz4+q6gZGb8pw=";
-
-  passthru.tests = { inherit (nixosTests.postgresql) anonymizer; };
-
-  nativeBuildInputs = [ makeWrapper ];
-  postInstall = ''
-    wrapProgram $out/bin/pg_dump_anon \
-      --prefix PATH : ${lib.makeBinPath [ postgresql ]}
-  '';
-
-  meta = {
-    description = "Export databases with data being anonymized with the anonymizer extension";
-    homepage = "https://postgresql-anonymizer.readthedocs.io/en/stable/";
-    maintainers = [
-      lib.maintainers.leona
-      lib.maintainers.osnyx
-    ];
-    license = lib.licenses.postgresql;
-    mainProgram = "pg_dump_anon";
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index eef772124785..75d85abf82c3 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2019,6 +2019,7 @@ mapAliases {
   peruse = throw "'peruse' has been removed as it depends on KDE Gear 5, which has reached EOL"; # Added 2025-08-20
   petrifoo = throw "'petrifoo' was remove due to lack of maintenance and relying on gtk2"; # Added 2025-12-02
   pfstools = throw "'pfstools' was removed because it was broken and depends on an old version of ImageMagick"; # added 2026-02-26
+  pg-dump-anon = throw "'pg-dump-anon' has been removed as it was removed upstream. Use pg_dump with a masked role instead"; # Added 2026-09-24
   pg_cron = throw "'pg_cron' has been removed. Use 'postgresqlPackages.pg_cron' instead."; # Added 2025-07-19
   pg_hll = throw "'pg_hll' has been removed. Use 'postgresqlPackages.pg_hll' instead."; # Added 2025-07-19
   pg_repack = throw "'pg_repack' has been removed. Use 'postgresqlPackages.pg_repack' instead."; # Added 2025-07-19
