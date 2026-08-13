From: "81reap" <prayag.bhakar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] duckdb-odbc: init at 1.5.5.0
Date: Thu, 13 Aug 2026 07:01:32 +0000
Message-ID: <552148.patch.4efc182c096d@nixpkgs.nixlore.dev>
In-Reply-To: <552148@nixpkgs.nixlore.dev>
References: <552148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552148/commits/4efc182c096db079a640beeea4a9d4e291bf9598
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: Claude-Code
---
 pkgs/by-name/du/duckdb-odbc/package.nix       | 60 +++++++++++++++++++
 .../libraries/unixODBCDrivers/default.nix     |  3 +
 2 files changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/du/duckdb-odbc/package.nix

diff --git a/pkgs/by-name/du/duckdb-odbc/package.nix b/pkgs/by-name/du/duckdb-odbc/package.nix
new file mode 100644
index 000000000000..bf07b8d21c4f
--- /dev/null
+++ b/pkgs/by-name/du/duckdb-odbc/package.nix
@@ -0,0 +1,60 @@
+{
+  cmake,
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+  runCommand,
+  stdenv,
+  unixodbc,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "duckdb-odbc";
+  version = "1.5.5.0";
+
+  src = fetchFromGitHub {
+    owner = "duckdb";
+    repo = "duckdb-odbc";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-uh4Jle/gbHyd4rUfoyW0u35fx9dcvEEzTg8QnuHdiwY=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [ unixodbc ];
+
+  strictDeps = true;
+
+  # The upstream build has no install rule; the driver is the single artifact.
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 libduckdb_odbc${stdenv.hostPlatform.extensions.sharedLibrary} \
+      -t $out/lib
+    runHook postInstall
+  '';
+
+  passthru = {
+    fancyName = "DuckDB";
+    driver = "lib/libduckdb_odbc${stdenv.hostPlatform.extensions.sharedLibrary}";
+    updateScript = nix-update-script { };
+    tests.isql-query = runCommand "duckdb-odbc-isql-query" { nativeBuildInputs = [ unixodbc ]; } ''
+      export ODBCSYSINI=$PWD
+      printf '[DuckDB]\nDriver = %s/${finalAttrs.passthru.driver}\n' \
+        ${finalAttrs.finalPackage} > odbcinst.ini
+      echo "select 41+1 as answer;" \
+        | isql -k "Driver=DuckDB;Database=:memory:" -b \
+        | grep -F "| 42"
+      touch $out
+    '';
+  };
+
+  meta = {
+    homepage = "https://duckdb.org/docs/current/clients/odbc/overview";
+    description = "ODBC driver for DuckDB";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+    maintainers = [ lib.maintainers._81reap ];
+  };
+})
diff --git a/pkgs/development/libraries/unixODBCDrivers/default.nix b/pkgs/development/libraries/unixODBCDrivers/default.nix
index cf619477391a..5b1c363f26ea 100644
--- a/pkgs/development/libraries/unixODBCDrivers/default.nix
+++ b/pkgs/development/libraries/unixODBCDrivers/default.nix
@@ -19,6 +19,7 @@
   fixDarwinDylibNames,
   fetchFromGitHub,
   psqlodbc,
+  duckdb-odbc,
 }:
 
 # Each of these ODBC drivers can be configured in your odbcinst.ini file using
@@ -42,6 +43,8 @@
     withLibiodbc = false;
   };
 
+  duckdb = duckdb-odbc;
+
   mariadb = stdenv.mkDerivation rec {
     pname = "mariadb-connector-odbc";
     version = "3.2.6";
