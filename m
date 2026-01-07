From: "Luc Perkins" <lucperkins@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresqlPackages.pg_search: init at 0.21.8
Date: Wed, 07 Jan 2026 22:36:22 +0000
Message-ID: <477892.patch.42d451bd1fc0@nixpkgs.nixlore.dev>
In-Reply-To: <477892@nixpkgs.nixlore.dev>
References: <477892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477892/commits/42d451bd1fc0669b23ca71c563c17767dbe8a8f7
X-GitHub-Login: lucperkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/pg_search.nix | 110 ++++++++++++++++++
 1 file changed, 110 insertions(+)
 create mode 100644 pkgs/servers/sql/postgresql/ext/pg_search.nix

diff --git a/pkgs/servers/sql/postgresql/ext/pg_search.nix b/pkgs/servers/sql/postgresql/ext/pg_search.nix
new file mode 100644
index 000000000000..38cafe5e9e3a
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/pg_search.nix
@@ -0,0 +1,110 @@
+{
+  buildPgrxExtension,
+  cargo-pgrx_0_16_1,
+  fetchFromGitHub,
+  fetchurl,
+  lib,
+  nix-update-script,
+  pkg-config,
+  postgresql,
+  stdenv,
+}:
+
+let
+  # https://github.com/paradedb/paradedb/blob/v0.21.8/Cargo.lock#L3316-L3346
+  linderaVersion = "1.4.1";
+  linderaWebsite = "https://lindera.dev";
+
+  # pg_search's tokenizer uses several language dictionaries used by the Lindera crate
+  dictionaries = {
+    # https://github.com/lindera/lindera/blob/v1.4.1/lindera-ko-dic/build.rs#L15-L22
+    lindera-ko-dic = rec {
+      language = "Korean";
+      filename = "mecab-ko-dic-2.1.1-20180720.tar.gz";
+      source = fetchurl {
+        url = "${linderaWebsite}/${filename}";
+        hash = "sha256-cCztIcYWfp2a68Z0q17lSvWNREOXXylA030FZ8AgWRo=";
+      };
+    };
+
+    # https://github.com/lindera/lindera/blob/v1.4.1/lindera-cc-cedict/build.rs#L15-L22
+    lindera-cc-cedict = rec {
+      language = "Chinese";
+      filename = "CC-CEDICT-MeCab-0.1.0-20200409.tar.gz";
+      source = fetchurl {
+        url = "${linderaWebsite}/${filename}";
+        hash = "sha256-7Tz54+yKgGR/DseD3Ana1DuMytLplPXqtv8TpB0JFsg=";
+      };
+    };
+
+    # https://github.com/lindera/lindera/blob/v1.4.1/lindera-ipadic/build.rs#L15-L22
+    lindera-ipadic = rec {
+      language = "Japanese";
+      filename = "mecab-ipadic-2.7.0-20250920.tar.gz";
+      source = fetchurl {
+        url = "${linderaWebsite}/${filename}";
+        hash = "sha256-p7qfZF/+cJTlauHEqB0QDfj7seKLvheSYi6XKOFi2z0=";
+      };
+    };
+  };
+in
+buildPgrxExtension (finalAttrs: {
+  pname = "pg_search";
+  version = "0.21.8";
+
+  src = fetchFromGitHub {
+    owner = "paradedb";
+    repo = "paradedb";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-gvQOfyFU8SVtAJTGw0EuRatfDVZRqpv7WhIqYYZYbgc=";
+  };
+
+  cargoHash = "sha256-NRrDmswQ+oiVNeIbhfhDA7k4wOxotTLsOuT7WMewX6Y=";
+
+  inherit postgresql;
+
+  # Lindera dictionaries are copied to a temporary directory and the
+  # LINDERA_CACHE environment variable prevents the build.rs files in
+  # the Lindera crates from downloading their dictionary from an
+  # external URL, which doesn't work in the Nix sandbox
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
+  # https://github.com/paradedb/paradedb/blob/v0.21.8/Cargo.toml#L38-L39
+  cargo-pgrx = cargo-pgrx_0_16_1;
+
+  # https://github.com/paradedb/paradedb/tree/v0.21.8/pg_search
+  cargoPgrxFlags = [
+    "--package"
+    "pg_search"
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  # pgrx tests try to install the extension into postgresql nix store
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
+    # https://github.com/paradedb/paradedb/blob/v0.21.8/pg_search/Cargo.toml#L14-L18
+    broken = lib.versionOlder postgresql.version "14";
+    platforms = postgresql.meta.platforms;
+  };
+})
