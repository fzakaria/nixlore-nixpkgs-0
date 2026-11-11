From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] postgresql_14: remove
Date: Wed, 11 Nov 2026 11:44:31 +0000
Message-ID: <586683.patch.57d0f5888ef7@nixpkgs.nixlore.dev>
In-Reply-To: <586683@nixpkgs.nixlore.dev>
References: <586683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586683/commits/57d0f5888ef71a345220187c3085a860ba62d737
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As it can be seen on endoflife.date[1], it's EOL.
For reference, we've documented why we're doing this so late[2] in the
release cycle.

[1] https://endoflife.date/postgresql
[2] https://nixos.org/manual/nixos/unstable/#module-services-postgres-versioning
---
 nixos/doc/manual/release-notes/rl-2611.section.md |  2 ++
 nixos/modules/services/databases/postgresql.nix   |  6 ++----
 pkgs/servers/sql/postgresql/14.nix                | 15 ---------------
 pkgs/servers/sql/postgresql/default.nix           |  1 -
 pkgs/servers/sql/postgresql/generic.nix           | 12 +++---------
 pkgs/top-level/aliases.nix                        |  3 +++
 pkgs/top-level/all-packages.nix                   |  3 ---
 7 files changed, 10 insertions(+), 32 deletions(-)
 delete mode 100644 pkgs/servers/sql/postgresql/14.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 3c14c6745a47..57b3149ee00c 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -401,6 +401,8 @@
 
 - `crowdsec` module has been rewritten. Some attributes have been moved and/or removed for better maintainability including bug fixes during startup.
 
+- `postgresql_14` has been removed since it reached its end of life.
+
 - `gitea` has been updated to major version 28.0.0. The full changelog can be found at <https://blog.gitea.com/release-of-28.0.0/> and the most important breaking changes are:
 
   - The `services.gitea.settings.server.DOMAIN` option has been removed upstream.
diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
index f5350ad727ad..83f43cd7e797 100644
--- a/nixos/modules/services/databases/postgresql.nix
+++ b/nixos/modules/services/databases/postgresql.nix
@@ -210,10 +210,8 @@ in
             pkgs.postgresql_17
           else if versionAtLeast config.system.stateVersion "24.11" then
             pkgs.postgresql_16
-          else if versionAtLeast config.system.stateVersion "23.11" then
-            pkgs.postgresql_15
           else
-            pkgs.postgresql_14
+            pkgs.postgresql_15
         '';
         description = ''
           The package being used by postgresql.
@@ -668,7 +666,7 @@ in
           else if versionAtLeast config.system.stateVersion "23.11" then
             pkgs.postgresql_15
           else if versionAtLeast config.system.stateVersion "22.05" then
-            pkgs.postgresql_14
+            mkThrow "14"
           else if versionAtLeast config.system.stateVersion "21.11" then
             mkThrow "13"
           else if versionAtLeast config.system.stateVersion "20.03" then
diff --git a/pkgs/servers/sql/postgresql/14.nix b/pkgs/servers/sql/postgresql/14.nix
deleted file mode 100644
index 24e008a90f5a..000000000000
--- a/pkgs/servers/sql/postgresql/14.nix
+++ /dev/null
@@ -1,15 +0,0 @@
-{
-  version = "14.25";
-  rev = "refs/tags/REL_14_25";
-  hash = "sha256-sPOtXwzoU1Gr5YBXwEy3Zi45Aoziv4ZGi4wCXAKUX2o=";
-  muslPatches = {
-    disable-test-collate-icu-utf8 = {
-      url = "https://git.alpinelinux.org/aports/plain/main/postgresql14/disable-test-collate.icu.utf8.patch?id=56999e6d0265ceff5c5239f85fdd33e146f06cb7";
-      hash = "sha256-jXe23AxnFjEl+TZQm4R7rStk2Leo08ctxMNmu1xr5zM=";
-    };
-    dont-use-locale-a = {
-      url = "https://git.alpinelinux.org/aports/plain/main/postgresql14/dont-use-locale-a-on-musl.patch?id=56999e6d0265ceff5c5239f85fdd33e146f06cb7";
-      hash = "sha256-fk+y/SvyA4Tt8OIvDl7rje5dLs3Zw+Ln1oddyYzerOo=";
-    };
-  };
-}
diff --git a/pkgs/servers/sql/postgresql/default.nix b/pkgs/servers/sql/postgresql/default.nix
index c8c57ec7ae76..3e92795e8a9d 100644
--- a/pkgs/servers/sql/postgresql/default.nix
+++ b/pkgs/servers/sql/postgresql/default.nix
@@ -9,7 +9,6 @@ let
   # version. In other words: Do not remove the second-to-last minor version from nixpkgs,
   # yet. Update first.
   versions = {
-    postgresql_14 = ./14.nix;
     postgresql_15 = ./15.nix;
     postgresql_16 = ./16.nix;
     postgresql_17 = ./17.nix;
diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
index 9d2215e2be96..cfd6151c6a82 100644
--- a/pkgs/servers/sql/postgresql/generic.nix
+++ b/pkgs/servers/sql/postgresql/generic.nix
@@ -125,7 +125,6 @@
 let
   atLeast = lib.versionAtLeast version;
   olderThan = lib.versionOlder version;
-  zstdEnabled = atLeast "15";
 
   dlSuffix = if olderThan "16" then ".so" else stdenv.hostPlatform.extensions.sharedLibrary;
 
@@ -248,7 +247,7 @@ stdenv'.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals icuSupport [ icu ]
   ++ lib.optionals jitSupport [ llvmPackages.llvm ]
-  ++ lib.optionals zstdEnabled [ zstd ]
+  ++ [ zstd ]
   ++ lib.optionals systemdSupport [ systemdLibs ]
   ++ lib.optionals uringSupport [ liburing ]
   ++ lib.optionals curlSupport [ curl ]
@@ -322,7 +321,7 @@ stdenv'.mkDerivation (finalAttrs: {
     ]
     ++ lib.optionals (withBlocksize != null) [ "--with-blocksize=${toString withBlocksize}" ]
     ++ lib.optionals (withWalBlocksize != null) [ "--with-wal-blocksize=${toString withWalBlocksize}" ]
-    ++ lib.optionals zstdEnabled [ "--with-zstd" ]
+    ++ [ "--with-zstd" ]
     ++ lib.optionals uringSupport [ "--with-liburing" ]
     ++ lib.optionals curlSupport [ "--with-libcurl" ]
     ++ lib.optionals numaSupport [ "--with-libnuma" ]
@@ -361,12 +360,7 @@ stdenv'.mkDerivation (finalAttrs: {
       else
         ./patches/relative-to-symlinks.patch
     )
-    (
-      if atLeast "15" then
-        ./patches/empty-pg-config-view-15+.patch
-      else
-        ./patches/empty-pg-config-view.patch
-    )
+    ./patches/empty-pg-config-view-15+.patch
     ./patches/less-is-more.patch
     ./patches/paths-for-split-outputs.patch
     ./patches/paths-with-postgresql-suffix.patch
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 1069d3d780e7..b0170973896e 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2239,11 +2239,14 @@ mapAliases {
   postgresql13JitPackages = throw "'postgresql13JitPackages' has been renamed to/replaced by 'postgresql13Packages'"; # Converted to throw 2025-10-27
   postgresql13Packages = throw "postgresql13Packages has been removed since it reached its EOL upstream"; # Added 2025-11-17
   postgresql14JitPackages = throw "'postgresql14JitPackages' has been renamed to/replaced by 'postgresql14Packages'"; # Converted to throw 2025-10-27
+  postgresql14Packages = throw "postgresql14Packages has been removed since postgresql_14 is EOL"; # Added 2026-11-11
   postgresql15JitPackages = throw "'postgresql15JitPackages' has been renamed to/replaced by 'postgresql15Packages'"; # Converted to throw 2025-10-27
   postgresql16JitPackages = throw "'postgresql16JitPackages' has been renamed to/replaced by 'postgresql16Packages'"; # Converted to throw 2025-10-27
   postgresql17JitPackages = throw "'postgresql17JitPackages' has been renamed to/replaced by 'postgresql17Packages'"; # Converted to throw 2025-10-27
   postgresql_13 = throw "postgresql_13 has been removed since it reached its EOL upstream"; # Added 2025-11-17
   postgresql_13_jit = throw "postgresql_13_jit has been removed since it reached its EOL upstream"; # Added 2025-11-17
+  postgresql_14 = throw "postgresql_14 has been removed since it reached its EOL upstream"; # Added 2026-11-11
+  postgresql_14_jit = throw "postgresql_14_jit has been removed since it reached its EOL upstream"; # Added 2026-11-11
   postgresqlJitPackages = throw "'postgresqlJitPackages' has been renamed to/replaced by 'postgresqlPackages'"; # Converted to throw 2025-10-27
   pot = throw "'pot' has been removed as it requires libsoup 2.4 which is EOL"; # Added 2025-10-09
   pothos = throw "'pothos' has been removed as it relies on pcre, and is unmaintained upstream"; # Added 2026-06-17
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a8692c69ce2c..33cc2b879bc9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7085,7 +7085,6 @@ with pkgs;
     ;
 
   inherit (postgresqlVersions)
-    postgresql_14
     postgresql_15
     postgresql_16
     postgresql_17
@@ -7094,7 +7093,6 @@ with pkgs;
     ;
 
   inherit (postgresqlJitVersions)
-    postgresql_14_jit
     postgresql_15_jit
     postgresql_16_jit
     postgresql_17_jit
@@ -7104,7 +7102,6 @@ with pkgs;
   postgresql = postgresql_18;
   postgresql_jit = postgresql_18_jit;
   postgresqlPackages = recurseIntoAttrs postgresql.pkgs;
-  postgresql14Packages = recurseIntoAttrs postgresql_14.pkgs;
   postgresql15Packages = recurseIntoAttrs postgresql_15.pkgs;
   postgresql16Packages = recurseIntoAttrs postgresql_16.pkgs;
   postgresql17Packages = recurseIntoAttrs postgresql_17.pkgs;
