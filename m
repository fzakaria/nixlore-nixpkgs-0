From: "algorithmiker" <104317939+algorithmiker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] tango-database: init at 5.25
Date: Fri, 22 Aug 2025 17:00:35 +0000
Message-ID: <435928.patch.1b23d3eddfb4@nixpkgs.nixlore.dev>
In-Reply-To: <435928@nixpkgs.nixlore.dev>
References: <435928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435928/commits/1b23d3eddfb44a2bb9f9221531cf2fea68923b0e
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/by-name/ta/tango-database/package.nix | 67 ++++++++++++++++++++++
 1 file changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/ta/tango-database/package.nix

diff --git a/pkgs/by-name/ta/tango-database/package.nix b/pkgs/by-name/ta/tango-database/package.nix
new file mode 100644
index 000000000000..b23b5e96cd01
--- /dev/null
+++ b/pkgs/by-name/ta/tango-database/package.nix
@@ -0,0 +1,67 @@
+{
+  stdenv,
+  lib,
+  cmake,
+  cppzmq,
+  fetchFromGitLab,
+  libjpeg,
+  mariadb,
+  mariadb-connector-c,
+  omniorb,
+  opentelemetry-cpp,
+  protobuf,
+  tango-cpp,
+}:
+
+# NOTE: You need to manually set up the database structure to run Tango successfully.
+# See $out/share/tango/db/create_db.sh
+stdenv.mkDerivation rec {
+  pname = "tango-database";
+  version = "5.25";
+
+  src = fetchFromGitLab {
+    owner = "tango-controls";
+    repo = "TangoDatabase";
+    tag = "Database-Release-${version}";
+    fetchSubmodules = true;
+    hash = "sha256-hu2TIPxXyUtLK3bHFHuBYho23TGLkmsHfxEabsjsvmE=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  buildInputs = [
+    cppzmq
+    libjpeg
+    mariadb.client
+    mariadb-connector-c.dev
+    omniorb
+    (opentelemetry-cpp.override {
+      enableGrpc = true;
+      enableHttp = true;
+    })
+    protobuf
+    tango-cpp
+  ];
+
+  # their FindMySQL.cmake fails to find these libraries,
+  # maybe because mariadb-connector-c puts its libraries into $out/lib/mariadb, not $out/lib?
+  cmakeFlags = [
+    "-DMySQL_INCLUDE_DIR=${mariadb-connector-c.dev}/include/mysql"
+    "-DMySQL_LIBRARY_DEBUG=${mariadb-connector-c}/lib/mariadb/libmariadb.so"
+    "-DMySQL_LIBRARY_RELEASE=${mariadb-connector-c}/lib/mariadb/libmariadb.so"
+  ];
+
+  postFixup = ''
+    patchelf --add-rpath ${mariadb-connector-c}/lib/mariadb $out/bin/Databaseds
+  '';
+
+  meta = {
+    description = "Tango distributed control system - database server";
+    homepage = "https://gitlab.com/tango-controls/TangoDatabase";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.gilice ];
+  };
+}
