From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresqlBuildExtension: remove references in bitcode files
Date: Sat, 17 Oct 2026 13:44:23 +0000
Message-ID: <575268.patch.29d35863129c@nixpkgs.nixlore.dev>
In-Reply-To: <575268@nixpkgs.nixlore.dev>
References: <575268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575268/commits/29d35863129c252e7fa9a22a4b810be6e4f2377a
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some extensions compile their JIT bitcode with debug info: postgis
passes autoconf's default CFLAGS ("-g -O2") through PG_CPPFLAGS, and
pg_textsearch hard-codes -g there. The DIFile entries then reference
headers in clang-wrapper, glibc-dev, postgresql-dev and other -dev
outputs, pulling the whole LLVM toolchain into the runtime closure.
Native objects are stripped, but the bitcode is not.

PostgreSQL already runs nuke-refs on its own bitcode, so do the same
for extensions. SQL-only extensions have no lib/, hence the check.

On x86_64-linux with PostgreSQL 18, this shrinks the closure of postgis
from 2.8 GiB to 654 MiB and of pg_textsearch from 2.4 GiB to 40 MiB.
JIT inlining from the processed postgis bitcode was verified to still
work.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../sql/postgresql/postgresqlBuildExtension.nix       | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/sql/postgresql/postgresqlBuildExtension.nix b/pkgs/servers/sql/postgresql/postgresqlBuildExtension.nix
index bcb566f722fd..655a53b3b2b8 100644
--- a/pkgs/servers/sql/postgresql/postgresqlBuildExtension.nix
+++ b/pkgs/servers/sql/postgresql/postgresqlBuildExtension.nix
@@ -61,6 +61,7 @@
   stdenv,
   postgresql,
   nix-update-script,
+  nukeReferences,
 }:
 
 lib.extendMkDerivation {
@@ -91,7 +92,11 @@ lib.extendMkDerivation {
       strictDeps = true;
       __structuredAttrs = true;
       buildInputs = [ postgresql ] ++ prevAttrs.buildInputs or [ ];
-      nativeBuildInputs = [ postgresql.pg_config ] ++ prevAttrs.nativeBuildInputs or [ ];
+      nativeBuildInputs = [
+        nukeReferences
+        postgresql.pg_config
+      ]
+      ++ prevAttrs.nativeBuildInputs or [ ];
 
       installFlags = [
         "DESTDIR=${placeholder "out"}"
@@ -147,6 +152,10 @@ lib.extendMkDerivation {
               exit 1
             fi
         fi
+
+        if [[ -d "$out/lib" ]]; then
+            find "$out/lib" -iname '*.bc' -type f -exec nuke-refs '{}' +
+        fi
       ''
       + prevAttrs.postInstall or "";
     };
