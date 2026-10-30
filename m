From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] fetchPnpmDeps: pin SQLite to 3.51.2 for the database dump
Date: Fri, 30 Oct 2026 01:27:45 +0000
Message-ID: <580769.patch.a5585ce5a269@nixpkgs.nixlore.dev>
In-Reply-To: <580769@nixpkgs.nixlore.dev>
References: <580769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580769/commits/a5585ce5a2694968414a4057150585ddc540daa6
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The SQLite 3.51.2 -> 3.53.3 backport (#553231) changed the `.dump`
output, BLOBs are now written as `x'...'` instead of `X'...'`. With
fetcherVersion >= 4, the pnpm 11 store index is dumped to an SQL file,
so this broke existing fetchPnpmDeps hashes.

Use a pinned SQLite 3.51.2 for the sqlite3 CLI generating the dump,
which restores the previous output. The pinned SQLite is only used to
produce the fetcher output, pnpmConfigHook keeps using the default one.

The fix for CVE-2026-11822 and CVE-2026-11824 (heap buffer overflow in
FTS5 with a crafted database), the reason for the SQLite bump, is
applied to the pinned SQLite. These are not reachable in the fetcher,
as the pnpm store index has no FTS5 tables, but this avoids shipping a
known vulnerable SQLite.

Not-cherry-picked-because: release-26.05 specific fix for the SQLite backport, master instead rewrites the dump with sed
Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../node/fetch-pnpm-deps/default.nix          |  5 +-
 .../node/fetch-pnpm-deps/sqlite.nix           | 61 +++++++++++++++++++
 2 files changed, 65 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/build-support/node/fetch-pnpm-deps/sqlite.nix

diff --git a/pkgs/build-support/node/fetch-pnpm-deps/default.nix b/pkgs/build-support/node/fetch-pnpm-deps/default.nix
index c35be84fa0a7..764c76a63912 100644
--- a/pkgs/build-support/node/fetch-pnpm-deps/default.nix
+++ b/pkgs/build-support/node/fetch-pnpm-deps/default.nix
@@ -16,6 +16,9 @@
 let
   pnpmLatest = pnpm;
 
+  # Pinned SQLite to keep hashes stable, see ./sqlite.nix
+  sqlite' = callPackage ./sqlite.nix { };
+
   supportedFetcherVersions = [
     1 # First version. Here to preserve backwards compatibility
     2 # Ensure consistent permissions. See https://github.com/NixOS/nixpkgs/pull/422975
@@ -87,7 +90,7 @@ in
               pnpm # from args
               pnpm.nodejs-slim
               pnpm-fixup-state-db'
-              sqlite
+              sqlite'
               writableTmpDirAsHomeHook
               yq
               zstd
diff --git a/pkgs/build-support/node/fetch-pnpm-deps/sqlite.nix b/pkgs/build-support/node/fetch-pnpm-deps/sqlite.nix
new file mode 100644
index 000000000000..dea5d10c64b5
--- /dev/null
+++ b/pkgs/build-support/node/fetch-pnpm-deps/sqlite.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  fetchpatch,
+  fetchurl,
+  sqlite,
+}:
+
+# SQLite 3.53.0 changed the `.dump` output, BLOBs are written as `x'...'` instead of `X'...'`.
+# This ends up in the output of `fetchPnpmDeps` with `fetcherVersion >= 4`,
+# so bumping SQLite on release-26.05 broke existing hashes.
+# Pin the version that was used when those hashes were generated.
+# This is only used to produce the fetcher output, never at runtime.
+let
+  archiveVersion = import ../../../development/libraries/sqlite/archive-version.nix lib;
+in
+sqlite.overrideAttrs (
+  finalAttrs: prevAttrs: {
+    version = "3.51.2";
+
+    src = fetchurl {
+      url = "https://sqlite.org/2026/sqlite-src-${archiveVersion finalAttrs.version}.zip";
+      hash = "sha256-hREPdi1QeUFNmd1deRe8P/fgWHbmzL0T2ElqOBfyCCk=";
+    };
+    docsrc = fetchurl {
+      url = "https://sqlite.org/2026/sqlite-doc-${archiveVersion finalAttrs.version}.zip";
+      hash = "sha256-xuMNB8XpwSaQHFTY18kKnBo3B4JFUX8GCzxpxN5Dv10=";
+    };
+
+    # The patches of `sqlite` are for 3.53.x
+    patches = [
+      # CVE-2026-11822, CVE-2026-11824: heap buffer overflow in FTS5 with a crafted database.
+      # Not reachable here, as the fetcher only processes the pnpm store index, which has no FTS5 tables,
+      # but patch it anyway to not ship a known vulnerable SQLite.
+      (fetchpatch {
+        name = "CVE-2026-11822-CVE-2026-11824.patch";
+        url = "https://github.com/sqlite/sqlite/commit/79db323ce14923a1bcc7b3b72679003c14c1cd7f.patch";
+        includes = [ "ext/fts5/fts5_index.c" ];
+        hash = "sha256-cC+arSFkf7usdQzbefhCp+J5NHWNIsaB84NHncHNEhI=";
+      })
+    ];
+    postPatch = "";
+
+    postInstall = ''
+      mkdir -p $doc/share/doc
+      unzip $docsrc
+      mv sqlite-doc-${archiveVersion finalAttrs.version} $doc/share/doc/sqlite
+    '';
+
+    # Already tested when this version was the default `sqlite`
+    doCheck = false;
+
+    meta = prevAttrs.meta // {
+      changelog = "https://www.sqlite.org/releaselog/${
+        lib.replaceStrings [ "." ] [ "_" ] finalAttrs.version
+      }.html";
+      identifiers = prevAttrs.meta.identifiers // {
+        cpeParts = lib.meta.cpeFullVersionWithVendor "sqlite" finalAttrs.version;
+      };
+    };
+  }
+)
