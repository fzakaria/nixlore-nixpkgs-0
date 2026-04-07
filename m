From: "Erin of Yukis" <erin-dev@ninetailed.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] syncstorage-rs: 0.21.1-unstable-2026-01-26 -> 0.22.1; add PostgreSQL variant
Date: Tue, 07 Apr 2026 02:22:01 +0000
Message-ID: <507460.patch.01db4d464db0@nixpkgs.nixlore.dev>
In-Reply-To: <507460@nixpkgs.nixlore.dev>
References: <507460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507460/commits/01db4d464db0db2febec966011c77667f91975a6
X-GitHub-Login: ntninja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Split package into two subpackages for MySQL and PostgreSQL each. The previous
`syncstorage-rs` package name points at the MySQL variant for backward
compatiblity.
---
 ...1-syncserver-tokenserver-postgres-db.patch | 26 +++++
 pkgs/by-name/sy/syncstorage-rs/common.nix     | 96 +++++++++++++++++++
 pkgs/by-name/sy/syncstorage-rs/mysql.nix      | 36 +++++++
 pkgs/by-name/sy/syncstorage-rs/package.nix    | 69 -------------
 pkgs/by-name/sy/syncstorage-rs/pgsql.nix      | 40 ++++++++
 pkgs/top-level/all-packages.nix               |  4 +
 6 files changed, 202 insertions(+), 69 deletions(-)
 create mode 100644 pkgs/by-name/sy/syncstorage-rs/01-syncserver-tokenserver-postgres-db.patch
 create mode 100644 pkgs/by-name/sy/syncstorage-rs/common.nix
 create mode 100644 pkgs/by-name/sy/syncstorage-rs/mysql.nix
 delete mode 100644 pkgs/by-name/sy/syncstorage-rs/package.nix
 create mode 100644 pkgs/by-name/sy/syncstorage-rs/pgsql.nix

diff --git a/pkgs/by-name/sy/syncstorage-rs/01-syncserver-tokenserver-postgres-db.patch b/pkgs/by-name/sy/syncstorage-rs/01-syncserver-tokenserver-postgres-db.patch
new file mode 100644
index 000000000000..e6dd63cfe6dc
--- /dev/null
+++ b/pkgs/by-name/sy/syncstorage-rs/01-syncserver-tokenserver-postgres-db.patch
@@ -0,0 +1,26 @@
+diff --git a/syncserver/Cargo.toml b/syncserver/Cargo.toml
+index 3f658f6..461a0df 100644
+--- a/syncserver/Cargo.toml
++++ b/syncserver/Cargo.toml
+@@ -70,7 +70,7 @@ slog-journald = "2.2.0"
+ default = ["mysql", "py_verifier"]
+ no_auth = []
+ py_verifier = ["tokenserver-auth/py", "tokenserver-common/py"]
+-mysql = ["syncstorage-db/mysql"]
+-postgres = ["syncstorage-db/postgres"]
+-spanner = ["syncstorage-db/spanner"]
++mysql = ["syncstorage-db/mysql", "tokenserver-db/mysql"]
++postgres = ["syncstorage-db/postgres", "tokenserver-db/postgres"]
++spanner = ["syncstorage-db/spanner", "tokenserver-db/mysql"]
+ actix-compress = ["actix-web/compress-brotli", "actix-web/compress-gzip", "actix-web/compress-zstd"]
+diff --git a/tokenserver-db/Cargo.toml b/tokenserver-db/Cargo.toml
+index c55b77f..ee68f92 100644
+--- a/tokenserver-db/Cargo.toml
++++ b/tokenserver-db/Cargo.toml
+@@ -25,6 +25,5 @@ temp-env.workspace = true
+ syncserver-settings = { path = "../syncserver-settings" }
+ 
+ [features]
+-default = ["mysql"]
+ mysql = ['tokenserver-mysql']
+ postgres = ['tokenserver-postgres']
diff --git a/pkgs/by-name/sy/syncstorage-rs/common.nix b/pkgs/by-name/sy/syncstorage-rs/common.nix
new file mode 100644
index 000000000000..10d845a8cee2
--- /dev/null
+++ b/pkgs/by-name/sy/syncstorage-rs/common.nix
@@ -0,0 +1,96 @@
+{
+  fetchFromGitHub,
+  fetchurl,
+  rustPlatform,
+  pkg-config,
+  python3,
+  cmake,
+  openssl,
+  makeBinaryWrapper,
+  lib,
+  nix-update-script,
+  nixosTests,
+  ...
+}:
+
+let
+  pyFxADeps = python3.withPackages (p: [
+    p.setuptools # imports pkg_resources
+    # remainder taken from requirements.txt
+    p.pyfxa
+    p.tokenlib
+    p.cryptography
+  ]);
+in
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "syncstorage-rs";
+  version = "0.22.1";
+
+  src = fetchFromGitHub {
+    owner = "mozilla-services";
+    repo = "syncstorage-rs";
+    rev = "${finalAttrs.version}";
+    hash = "sha256-eo8+6wQQRRjvazE3A7+pJfAtTYKUE3ATTTos/yhqaXI=";
+  };
+
+  # set cargoHash in override
+  #
+  # Has to pull from `finalAttrs` here since overriding using `.overrideAttrs`
+  # does not appear to work for `rustPlatform.buildRustPackage` attributes.
+  cargoHash = finalAttrs.cargoHash;
+
+  # required by utoipa-swagger-ui rust crate as ZIP file
+  swaggerUI = fetchurl {
+    url = "https://github.com/swagger-api/swagger-ui/archive/refs/tags/v5.17.14.zip";
+    hash = "sha256-SBJE0IEgl7Efuu73n3HZQrFxYX+cn5UU5jrL4T5xzNw=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    makeBinaryWrapper
+    pkg-config
+    python3
+  ];
+
+  buildAndTestSubdir = "syncserver";
+  buildNoDefaultFeatures = true;
+
+  # Add database features in override
+  #
+  # Has to pull from `finalAttrs` here since overriding using `.overrideAttrs`
+  # does not appear to work for `rustPlatform.buildRustPackage` attributes.
+  buildFeatures = finalAttrs.buildFeatures ++ [
+    "py_verifier"
+  ];
+
+  # Add database backend dependencies in override
+  buildInputs = [
+    openssl
+  ];
+
+  preFixup = ''
+    wrapProgram $out/bin/syncserver \
+      --prefix PATH : ${lib.makeBinPath [ pyFxADeps ]}
+  '';
+
+  # cause utoipa-swagger-ui crate to use Swagger UI version downloaded by Nix
+  SWAGGER_UI_DOWNLOAD_URL = "file:${finalAttrs.swaggerUI}";
+
+  # almost all tests need a DB to test against
+  doCheck = false;
+
+  passthru.updateScript = nix-update-script { };
+
+  passthru.tests = { inherit (nixosTests) firefox-syncserver; };
+
+  meta = {
+    description = "Mozilla Sync Storage built with Rust";
+    homepage = "https://github.com/mozilla-services/syncstorage-rs";
+    changelog = "https://github.com/mozilla-services/syncstorage-rs/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.mpl20;
+    maintainers = [ ];
+    platforms = lib.platforms.linux;
+    mainProgram = "syncserver";
+  };
+})
diff --git a/pkgs/by-name/sy/syncstorage-rs/mysql.nix b/pkgs/by-name/sy/syncstorage-rs/mysql.nix
new file mode 100644
index 000000000000..44b002e75e80
--- /dev/null
+++ b/pkgs/by-name/sy/syncstorage-rs/mysql.nix
@@ -0,0 +1,36 @@
+{
+  fetchFromGitHub,
+  fetchurl,
+  rustPlatform,
+  pkg-config,
+  python3,
+  cmake,
+  openssl,
+  libmysqlclient,
+  makeBinaryWrapper,
+  lib,
+  nix-update-script,
+  nixosTests,
+}@args:
+
+(import ./common.nix args).overrideAttrs (
+  finalAttrs: prevAttrs: {
+    pname = "${prevAttrs.pname}-mysql";
+
+    cargoHash = "sha256-YgJPDGT0aeCi/x42o6H42ivCiBhP5hhgIEukYfWX1Gg=";
+
+    buildFeatures = [
+      "mysql"
+    ];
+
+    buildInputs = prevAttrs.buildInputs ++ [
+      libmysqlclient
+    ];
+
+    passthru.tests = { inherit (nixosTests) firefox-syncserver-mariadb; };
+
+    meta = prevAttrs.meta // {
+      description = "${prevAttrs.meta.description} (MySQL database build)";
+    };
+  }
+)
diff --git a/pkgs/by-name/sy/syncstorage-rs/package.nix b/pkgs/by-name/sy/syncstorage-rs/package.nix
deleted file mode 100644
index d177af7c8a82..000000000000
--- a/pkgs/by-name/sy/syncstorage-rs/package.nix
+++ /dev/null
@@ -1,69 +0,0 @@
-{
-  fetchFromGitHub,
-  rustPlatform,
-  pkg-config,
-  python3,
-  cmake,
-  libmysqlclient,
-  makeBinaryWrapper,
-  lib,
-  nix-update-script,
-  nixosTests,
-}:
-
-let
-  pyFxADeps = python3.withPackages (p: [
-    p.setuptools # imports pkg_resources
-    # remainder taken from requirements.txt
-    p.pyfxa
-    p.tokenlib
-    p.cryptography
-  ]);
-in
-
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "syncstorage-rs";
-  version = "0.21.1-unstable-2026-01-26";
-
-  src = fetchFromGitHub {
-    owner = "mozilla-services";
-    repo = "syncstorage-rs";
-    rev = "11659d98f9c69948a0aab353437ce2036c388711";
-    hash = "sha256-G37QvxTNh/C3gmKG0UYHI6QBr0F+KLGRNI/Sx33uOsc=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    makeBinaryWrapper
-    pkg-config
-    python3
-  ];
-
-  buildInputs = [
-    libmysqlclient
-  ];
-
-  preFixup = ''
-    wrapProgram $out/bin/syncserver \
-      --prefix PATH : ${lib.makeBinPath [ pyFxADeps ]}
-  '';
-
-  cargoHash = "sha256-9Dcf5mDyK/XjsKTlCPXTHoBkIq+FFPDg1zfK24Y9nHQ=";
-
-  # almost all tests need a DB to test against
-  doCheck = false;
-
-  passthru.updateScript = nix-update-script { };
-
-  passthru.tests = { inherit (nixosTests) firefox-syncserver; };
-
-  meta = {
-    description = "Mozilla Sync Storage built with Rust";
-    homepage = "https://github.com/mozilla-services/syncstorage-rs";
-    changelog = "https://github.com/mozilla-services/syncstorage-rs/releases/tag/${finalAttrs.version}";
-    license = lib.licenses.mpl20;
-    maintainers = [ ];
-    platforms = lib.platforms.linux;
-    mainProgram = "syncserver";
-  };
-})
diff --git a/pkgs/by-name/sy/syncstorage-rs/pgsql.nix b/pkgs/by-name/sy/syncstorage-rs/pgsql.nix
new file mode 100644
index 000000000000..095786489de2
--- /dev/null
+++ b/pkgs/by-name/sy/syncstorage-rs/pgsql.nix
@@ -0,0 +1,40 @@
+{
+  fetchFromGitHub,
+  fetchurl,
+  rustPlatform,
+  pkg-config,
+  python3,
+  cmake,
+  openssl,
+  libpq,
+  makeBinaryWrapper,
+  lib,
+  nix-update-script,
+  nixosTests,
+}@args:
+
+(import ./common.nix args).overrideAttrs (
+  finalAttrs: prevAttrs: {
+    pname = "${prevAttrs.pname}-pgsql";
+
+    cargoHash = "sha256-YgJPDGT0aeCi/x42o6H42ivCiBhP5hhgIEukYfWX1Gg=";
+
+    patches = [
+      ./01-syncserver-tokenserver-postgres-db.patch
+    ];
+
+    buildFeatures = [
+      "postgres"
+    ];
+
+    buildInputs = prevAttrs.buildInputs ++ [
+      libpq
+    ];
+
+    passthru.tests = { inherit (nixosTests) firefox-syncserver-postgresql; };
+
+    meta = prevAttrs.meta // {
+      description = "${prevAttrs.meta.description} (PostgreSQL database build)";
+    };
+  }
+)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0c6306892b86..93c5a54894b8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12465,4 +12465,8 @@ with pkgs;
   gpac-unstable = callPackage ../by-name/gp/gpac/package.nix {
     releaseChannel = "unstable";
   };
+
+  syncstorage-rs-mysql = callPackage ../by-name/sy/syncstorage-rs/mysql.nix { };
+  syncstorage-rs-pgsql = callPackage ../by-name/sy/syncstorage-rs/pgsql.nix { };
+  syncstorage-rs = callPackage ../by-name/sy/syncstorage-rs/mysql.nix { }; # Compatibility alias
 }
