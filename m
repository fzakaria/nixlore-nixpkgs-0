From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/17] rethinkdb: move to pkgs/by-name
Date: Wed, 18 Feb 2026 23:03:49 +0000
Message-ID: <491903.patch.0fd7a8a6e80d@nixpkgs.nixlore.dev>
In-Reply-To: <491903@nixpkgs.nixlore.dev>
References: <491903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491903/commits/0fd7a8a6e80d6107368c05d1a34f542be1fa35e5
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/re/rethinkdb/package.nix    | 89 ++++++++++++++++++++++++
 pkgs/servers/nosql/rethinkdb/default.nix | 87 -----------------------
 pkgs/top-level/all-packages.nix          |  6 --
 3 files changed, 89 insertions(+), 93 deletions(-)
 create mode 100644 pkgs/by-name/re/rethinkdb/package.nix
 delete mode 100644 pkgs/servers/nosql/rethinkdb/default.nix

diff --git a/pkgs/by-name/re/rethinkdb/package.nix b/pkgs/by-name/re/rethinkdb/package.nix
new file mode 100644
index 000000000000..c3891fa61551
--- /dev/null
+++ b/pkgs/by-name/re/rethinkdb/package.nix
@@ -0,0 +1,89 @@
+{
+  lib,
+  clangStdenv,
+  fetchurl,
+  which,
+  m4,
+  protobuf_21,
+  boost,
+  zlib,
+  curl,
+  openssl,
+  icu,
+  jemalloc,
+  cctools,
+  python3Packages,
+  makeWrapper,
+}:
+let
+  stdenv = clangStdenv;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "rethinkdb";
+  version = "2.4.4";
+
+  src = fetchurl {
+    url = "https://download.rethinkdb.com/repository/raw/dist/rethinkdb-${finalAttrs.version}.tgz";
+    hash = "sha256-UJEjdgK2KDDbLLParKarNGMjI3QeZxDC8N5NhPRCcR8=";
+  };
+
+  postPatch = ''
+    substituteInPlace external/quickjs_*/Makefile \
+      --replace "gcc-ar" "${stdenv.cc.targetPrefix}ar" \
+      --replace "gcc" "${stdenv.cc.targetPrefix}cc"
+  '';
+
+  preConfigure = ''
+    export ALLOW_WARNINGS=1
+    patchShebangs .
+  '';
+
+  configureFlags = lib.optionals (!stdenv.hostPlatform.isDarwin) [
+    "--with-jemalloc"
+    "--lib-path=${jemalloc}/lib"
+  ];
+
+  makeFlags = [ "rethinkdb" ];
+
+  buildInputs = [
+    protobuf_21
+    boost
+    zlib
+    curl
+    openssl
+    icu
+  ]
+  ++ lib.optional (!stdenv.hostPlatform.isDarwin) jemalloc
+  ++ lib.optional stdenv.hostPlatform.isDarwin cctools;
+
+  nativeBuildInputs = [
+    which
+    m4
+    python3Packages.python
+    makeWrapper
+  ];
+
+  enableParallelBuilding = true;
+
+  postInstall = ''
+    wrapProgram $out/bin/rethinkdb \
+      --prefix PATH ":" "${python3Packages.rethinkdb}/bin"
+  '';
+
+  meta = {
+    description = "Open-source distributed database built with love";
+    mainProgram = "rethinkdb";
+    longDescription = ''
+      RethinkDB is built to store JSON documents, and scale to
+      multiple machines with very little effort. It has a pleasant
+      query language that supports really useful queries like table
+      joins and group by, and is easy to setup and learn.
+    '';
+    homepage = "https://rethinkdb.com";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [
+      thoughtpolice
+    ];
+  };
+})
diff --git a/pkgs/servers/nosql/rethinkdb/default.nix b/pkgs/servers/nosql/rethinkdb/default.nix
deleted file mode 100644
index f6842768af6a..000000000000
--- a/pkgs/servers/nosql/rethinkdb/default.nix
+++ /dev/null
@@ -1,87 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  which,
-  m4,
-  protobuf,
-  boost,
-  zlib,
-  curl,
-  openssl,
-  icu,
-  jemalloc,
-  libtool,
-  python3Packages,
-  makeWrapper,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "rethinkdb";
-  version = "2.4.4";
-
-  src = fetchurl {
-    url = "https://download.rethinkdb.com/repository/raw/dist/${pname}-${version}.tgz";
-    hash = "sha256-UJEjdgK2KDDbLLParKarNGMjI3QeZxDC8N5NhPRCcR8=";
-  };
-
-  postPatch = ''
-    substituteInPlace external/quickjs_*/Makefile \
-      --replace "gcc-ar" "${stdenv.cc.targetPrefix}ar" \
-      --replace "gcc" "${stdenv.cc.targetPrefix}cc"
-  '';
-
-  preConfigure = ''
-    export ALLOW_WARNINGS=1
-    patchShebangs .
-  '';
-
-  configureFlags = lib.optionals (!stdenv.hostPlatform.isDarwin) [
-    "--with-jemalloc"
-    "--lib-path=${jemalloc}/lib"
-  ];
-
-  makeFlags = [ "rethinkdb" ];
-
-  buildInputs = [
-    protobuf
-    boost
-    zlib
-    curl
-    openssl
-    icu
-  ]
-  ++ lib.optional (!stdenv.hostPlatform.isDarwin) jemalloc
-  ++ lib.optional stdenv.hostPlatform.isDarwin libtool;
-
-  nativeBuildInputs = [
-    which
-    m4
-    python3Packages.python
-    makeWrapper
-  ];
-
-  enableParallelBuilding = true;
-
-  postInstall = ''
-    wrapProgram $out/bin/rethinkdb \
-      --prefix PATH ":" "${python3Packages.rethinkdb}/bin"
-  '';
-
-  meta = {
-    description = "Open-source distributed database built with love";
-    mainProgram = "rethinkdb";
-    longDescription = ''
-      RethinkDB is built to store JSON documents, and scale to
-      multiple machines with very little effort. It has a pleasant
-      query language that supports really useful queries like table
-      joins and group by, and is easy to setup and learn.
-    '';
-    homepage = "https://rethinkdb.com";
-    license = lib.licenses.asl20;
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [
-      thoughtpolice
-    ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fcd7247313a4..ebf46bed3ca2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8439,12 +8439,6 @@ with pkgs;
 
   pypiserver = with python3Packages; toPythonApplication pypiserver;
 
-  rethinkdb = callPackage ../servers/nosql/rethinkdb {
-    stdenv = clangStdenv;
-    libtool = cctools;
-    protobuf = protobuf_21;
-  };
-
   samba4 = callPackage ../servers/samba/4.x.nix { };
 
   samba = samba4;
