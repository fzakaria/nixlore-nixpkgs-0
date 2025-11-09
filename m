From: "Luc Perkins" <lucperkins@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresqlPackages.pg_search: init at 0.19.5
Date: Sun, 09 Nov 2025 16:23:29 +0000
Message-ID: <460095.patch.f7ad5137b7dc@nixpkgs.nixlore.dev>
In-Reply-To: <460095@nixpkgs.nixlore.dev>
References: <460095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460095/commits/f7ad5137b7dc9f3f90f865f9d88d5bf9e6e00670
X-GitHub-Login: lucperkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/rust/cargo-pgrx/pinned.nix          |   6 +
 pkgs/servers/sql/postgresql/ext/pg_search.nix | 106 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   1 +
 3 files changed, 113 insertions(+)
 create mode 100644 pkgs/servers/sql/postgresql/ext/pg_search.nix

diff --git a/pkgs/development/tools/rust/cargo-pgrx/pinned.nix b/pkgs/development/tools/rust/cargo-pgrx/pinned.nix
index 8e33f655528c..7e3844355df3 100644
--- a/pkgs/development/tools/rust/cargo-pgrx/pinned.nix
+++ b/pkgs/development/tools/rust/cargo-pgrx/pinned.nix
@@ -12,6 +12,12 @@
     cargoHash = "sha256-pnMxWWfvr1/AEp8DvG4awig8zjdHizJHoZ5RJA8CL08=";
   };
 
+  cargo-pgrx_0_15_0 = {
+    version = "0.15.0";
+    hash = "sha256-sksRfNV6l8YbdI6fzrEtanpDVV4sh14JXLqYBydHwy0=";
+    cargoHash = "sha256-c+n1bJMO9254kT4e6exVNhlIouzkkzrRIOVzR9lZeg4=";
+  };
+
   cargo-pgrx_0_16_0 = {
     version = "0.16.0";
     hash = "sha256-emNR7fXNVD9sY/Mdno7mwpH6l/7AD28cBUsFRn9je50=";
diff --git a/pkgs/servers/sql/postgresql/ext/pg_search.nix b/pkgs/servers/sql/postgresql/ext/pg_search.nix
new file mode 100644
index 000000000000..489a8695847d
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/pg_search.nix
@@ -0,0 +1,106 @@
+{
+  buildPgrxExtension,
+  cargo-pgrx_0_15_0,
+  fetchFromGitHub,
+  fetchurl,
+  lib,
+  nix-update-script,
+  postgresql,
+}:
+
+let
+  # corresponds to the version of pgrx* packages in the workspace Cargo.lock:
+  # https://github.com/paradedb/paradedb/blob/v0.19.5/Cargo.lock#L3228-L3230
+  cargoPgrxPkg = cargo-pgrx_0_15_0;
+
+  # https://github.com/paradedb/paradedb/blob/v0.19.5/Cargo.lock#L2588-L2616
+  linderaVersion = "0.43.3";
+  linderaWebsite = "https://lindera.dev";
+
+  # pg_search's tokenizer uses several language dictionaries used by the Lindera crate
+  dictionaries = {
+    # https://github.com/lindera/lindera/blob/v0.43.3/lindera-ko-dic/build.rs#L14
+    lindera-ko-dic = rec {
+      language = "Korean";
+      filename = "mecab-ko-dic-2.1.1-20180720.tar.gz";
+      source = fetchurl {
+        url = "${linderaWebsite}/${filename}";
+        hash = "sha256-cCztIcYWfp2a68Z0q17lSvWNREOXXylA030FZ8AgWRo=";
+      };
+    };
+
+    # https://github.com/lindera/lindera/blob/v0.43.3/lindera-cc-cedict/build.rs#L14
+    lindera-cc-cedict = rec {
+      language = "Chinese";
+      filename = "CC-CEDICT-MeCab-0.1.0-20200409.tar.gz";
+      source = fetchurl {
+        url = "${linderaWebsite}/${filename}";
+        hash = "sha256-7Tz54+yKgGR/DseD3Ana1DuMytLplPXqtv8TpB0JFsg=";
+      };
+    };
+
+    # https://github.com/lindera/lindera/blob/v0.43.3/lindera-ipadic/build.rs#L14
+    lindera-ipadic = rec {
+      language = "Japanese";
+      filename = "mecab-ipadic-2.7.0-20070801.tar.gz";
+      source = fetchurl {
+        url = "${linderaWebsite}/${filename}";
+        hash = "sha256-CZ5G6A1V58DWkGeDr/cTdI4a6Q9Gxe+W7BU7vwm/VVA";
+      };
+    };
+  };
+in
+buildPgrxExtension (finalAttrs: {
+  pname = "pg_search";
+  version = "0.19.5";
+
+  src = fetchFromGitHub {
+    owner = "paradedb";
+    repo = "paradedb";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-/7AHKUUJW1wh39pUXlVEIykobE2IRMul3pWxoUCdKjA=";
+  };
+
+  cargoHash = "sha256-Yn4D8oaENExqzx1p/9OTEKsVnlJDitn1JST6rhHGPrw=";
+
+  inherit postgresql;
+
+  # Lindera dictionaries are copied to a temporary directory and the
+  # LINDERA_CACHE environment variable prevents the build.rs files in
+  # the Lindera crates from downloading their dictionary from an
+  # external URL, which doesn't work in the Nix sandbow
+  preConfigure = ''
+    export LINDERA_CACHE=$TMPDIR/lindera-cache
+    mkdir -p $LINDERA_CACHE/${linderaVersion}
+
+    ${lib.concatMapStringsSep "\n" (dict: ''
+      echo "Copying ${dict.language} dictionary to Lindera cache"
+      cp ${dict.source} $LINDERA_CACHE/${linderaVersion}/${dict.filename}
+    '') (lib.attrValues dictionaries)}
+
+    echo "Lindera cache prepared at $LINDERA_CACHE"
+  '';
+
+  cargo-pgrx = cargoPgrxPkg;
+
+  # https://github.com/paradedb/paradedb/tree/v0.19.5/pg_search
+  cargoPgrxFlags = [
+    "--package"
+    "pg_search"
+  ];
+
+  # tests don't pass on darwin and not yet tried on Linux
+  doCheck = false;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Transactional Elasticsearch alternative as a PostgreSQL extension";
+    homepage = "https://paradedb.com";
+    changelog = "https://github.com/paradedb/paradedb/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.agpl3Only;
+    maintainers = [ lib.maintainers.lucperkins ];
+    broken = lib.versionOlder postgresql.version "14" || lib.versionAtLeast postgresql.version "18";
+    platforms = postgresql.meta.platforms;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1a89aeaffa4e..d036160e7033 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5303,6 +5303,7 @@ with pkgs;
   inherit (callPackages ../development/tools/rust/cargo-pgrx { })
     cargo-pgrx_0_12_0_alpha_1
     cargo-pgrx_0_12_6
+    cargo-pgrx_0_15_0
     cargo-pgrx_0_16_0
     cargo-pgrx_0_16_1
     cargo-pgrx
