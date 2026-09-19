From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] gel-server: init at 7.1
Date: Sat, 19 Sep 2026 14:28:36 +0000
Message-ID: <564944.patch.9dca634fe766@nixpkgs.nixlore.dev>
In-Reply-To: <564944@nixpkgs.nixlore.dev>
References: <564944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564944/commits/9dca634fe7669c32262859dc116cab4846f81afb
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Native Gel database server built against gel-postgresql (wired via
EDGEDB_BUILD_PG_CONFIG). Only the build_py / build_ext (Cython +
Rust) / build_parsers / build_metadata setup.py subcommands run;
build_postgres and build_ui never run here.

Assisted-by: OpenCode (Muse Spark)
---
 pkgs/by-name/ge/gel-server/package.nix | 139 +++++++++++++++++++++++++
 1 file changed, 139 insertions(+)
 create mode 100644 pkgs/by-name/ge/gel-server/package.nix

diff --git a/pkgs/by-name/ge/gel-server/package.nix b/pkgs/by-name/ge/gel-server/package.nix
new file mode 100644
index 000000000000..ac4800098fbe
--- /dev/null
+++ b/pkgs/by-name/ge/gel-server/package.nix
@@ -0,0 +1,139 @@
+# Gel database server (geldata/gel), built without the in-tree
+# PostgreSQL: the Gel-tracked fork comes from the gel-postgresql package
+# and is wired via EDGEDB_BUILD_PG_CONFIG (setup.py honors the env
+# fallback when --pg-config is absent). Only the build_py / build_ext
+# (Cython + Rust) / build_parsers / build_metadata subcommands run;
+# build_postgres and build_ui are intentionally never invoked here.
+{
+  lib,
+  fetchFromGitHub,
+  python312Packages,
+  rustPlatform,
+  pkg-config,
+  openssl,
+  gel-postgresql,
+  gel-server,
+  testers,
+}:
+python312Packages.buildPythonApplication rec {
+  pname = "gel-server";
+  version = "7.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "geldata";
+    repo = "gel";
+    rev = "e0ef1b92dec1910bb40585c7a818944c4717ec29";
+    hash = "sha256-1VmaVEwFpt2ZpAQzH/9ravn4D51gyEGBeeDBu1pyHwk=";
+  };
+
+  py-pgproto = fetchFromGitHub {
+    owner = "MagicStack";
+    repo = "py-pgproto";
+    rev = "9f415b2c834df119422c011e5163e21064bff6ad";
+    hash = "sha256-ZVw2+FM0R7MeUTKh8u0+p8puERWrRmWKtvDbtg5+e4A=";
+  };
+
+  libpg-query = fetchFromGitHub {
+    owner = "geldata";
+    repo = "libpg_query";
+    rev = "e6028fb253c3ea75aea5c67bd3178538d8fde049";
+    hash = "sha256-IMT3R6HEAVyCXElpH5p4Es67ZYBXDy6XhmMVt+wrVwc=";
+  };
+
+  postUnpack = ''
+    # Assemble the submodules setup.py expects, without the postgres/
+    # submodule (built separately as gel-postgresql).
+    cp -r ${py-pgproto} source/edb/server/pgproto
+    chmod -R u+w source/edb/server/pgproto
+    cp -r ${libpg-query} source/edb/pgsql/parser/libpg_query
+    chmod -R u+w source/edb/pgsql/parser/libpg_query
+  '';
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit src;
+    name = "${pname}-${version}-cargo-deps";
+    # Resolved from the first worker build log (standard fakeHash flow).
+    hash = lib.fakeHash;
+  };
+
+  build-system = with python312Packages; [
+    setuptools
+    cython
+    setuptools-rust
+    wheel
+    packaging
+    parsing
+    gel
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+    rustPlatform.cargoSetupHook
+  ];
+
+  buildInputs = [
+    openssl
+  ];
+
+  dependencies = with python312Packages; [
+    gel
+    httptools
+    immutables
+    parsing
+    uvloop
+    click
+    cryptography
+    graphql-core
+    psutil
+    setproctitle
+    webauthn
+    argon2-cffi
+    aiosmtplib
+    tiktoken
+    mistral-common
+    calver
+  ];
+
+  # Bypass the default `build` (which would build in-tree postgres, the UI,
+  # and git-clone pgvector): run only the server subcommands, then install
+  # from the build tree. pg_config points at the Gel-tracked fork.
+  __structuredAttrs = true;
+
+  EDGEDB_BUILD_PG_CONFIG = "${gel-postgresql}/bin/pg_config";
+
+  buildPhase = ''
+    runHook preBuild
+    python setup.py build_py build_ext build_parsers build_metadata
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    python setup.py install --skip-build --prefix=$out
+    runHook postInstall
+  '';
+
+  pythonImportsCheck = ["edb"];
+
+  passthru.tests.version = testers.testVersion {
+    package = gel-server;
+    command = "gel-server --version";
+  };
+
+  meta = {
+    description = "Gel database server";
+    longDescription = ''
+      Native Gel 7.1 server built against the Gel-tracked PostgreSQL
+      fork (gel-postgresql, wired via EDGEDB_BUILD_PG_CONFIG). The
+      in-tree postgres/UI builds never run here; pgvector and
+      edb_stat_statements ship inside gel-postgresql.
+    '';
+    homepage = "https://github.com/geldata/gel";
+    changelog = "https://github.com/geldata/gel/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    mainProgram = "gel-server";
+    # Linux-only review scope; Darwin builds are untested, do not advertise.
+    platforms = lib.platforms.linux;
+  };
+}
