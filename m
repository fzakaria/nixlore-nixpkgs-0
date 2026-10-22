From: "Josep Bigorra" <jjbigorra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] guile-dbd-mysql: init at 2.1.8
Date: Thu, 22 Oct 2026 13:46:25 +0000
Message-ID: <577389.patch.021115a53fd6@nixpkgs.nixlore.dev>
In-Reply-To: <577389@nixpkgs.nixlore.dev>
References: <577389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577389/commits/021115a53fd689ca01cfd692bf071d0ef5ced133
X-GitHub-Login: jjba23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

MariaDB/MySQL driver for GNU Guile's database interface.
---
 pkgs/by-name/gu/guile-dbd-mysql/package.nix | 70 +++++++++++++++++++++
 1 file changed, 70 insertions(+)
 create mode 100644 pkgs/by-name/gu/guile-dbd-mysql/package.nix

diff --git a/pkgs/by-name/gu/guile-dbd-mysql/package.nix b/pkgs/by-name/gu/guile-dbd-mysql/package.nix
new file mode 100644
index 000000000000..8e75a5f81ed2
--- /dev/null
+++ b/pkgs/by-name/gu/guile-dbd-mysql/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  guile,
+  guile-dbi,
+  libtool,
+  mariadb-connector-c,
+  perl,
+  pkg-config,
+  texinfo,
+  zlib,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "guile-dbd-mysql";
+  version = "2.1.8";
+
+  src = fetchFromGitHub {
+    owner = "opencog";
+    repo = "guile-dbi";
+    tag = "guile-dbi-${finalAttrs.version}";
+    hash = "sha256-nB6q/BPRIvzP83dJWnn7Bq6zZCNQ3pJ20MDEJZAkdYg=";
+  };
+
+  sourceRoot = "source/guile-dbd-mysql";
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    autoreconfHook
+    guile
+    libtool
+    (lib.getDev mariadb-connector-c)
+    perl
+    pkg-config
+    texinfo
+  ];
+  buildInputs = [
+    guile
+    guile-dbi
+    mariadb-connector-c
+    zlib
+  ];
+
+  postPatch = ''
+    # MariaDB's connector installs its headers as <mysql/…> and the library as
+    # libmariadb, so look for that instead of the MySQL names.
+    substituteInPlace configure.ac \
+      --replace-fail mariadbclient mariadb
+    substituteInPlace src/guile-dbd-mysql.c \
+      --replace-fail '<mariadb/' '<mysql/'
+  '';
+
+  preConfigure = ''
+    # The connector keeps libmariadb.so in lib/mariadb, which is not in the
+    # linker's default search path; configure looks for it before it starts
+    # using mariadb_config's flags.
+    export LIBS="-L${lib.getLib mariadb-connector-c}/lib/mariadb ''${LIBS:-}"
+  '';
+
+  meta = {
+    homepage = "https://github.com/opencog/guile-dbi";
+    description = "MariaDB/MySQL driver for GNU Guile's database interface";
+    license = lib.licenses.gpl2Plus;
+    maintainers = [ lib.maintainers.jjba23 ];
+    platforms = guile.meta.platforms;
+  };
+})
