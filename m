From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/19] typedb: init at 3.13.0
Date: Sat, 19 Sep 2026 23:13:06 +0000
Message-ID: <565068.patch.5effda1803e1@nixpkgs.nixlore.dev>
In-Reply-To: <565068@nixpkgs.nixlore.dev>
References: <565068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565068/commits/5effda1803e1ac4b6c94f9ede48e3524d8a692dc
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Source-built server via rustPlatform.buildRustPackage (installed as
typedb-server, version from the VERSION file). Hermetic unit gates
(--lib --bins); integration suites stay with upstream CI. Version
smoke test included.
---
 maintainers/maintainer-list.nix |  6 +++
 pkgs/by-name/typedb/package.nix | 78 +++++++++++++++++++++++++++++++++
 2 files changed, 84 insertions(+)
 create mode 100644 pkgs/by-name/typedb/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 45b211cbc521..e1b5c741af87 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4205,6 +4205,12 @@
     githubId = 5555066;
     name = "Andrew Cann";
   };
+  caniko = {
+    email = "gpg@rotas.mozmail.com";
+    github = "caniko";
+    githubId = 29519599;
+    name = "Can H. Tartanoglu";
+  };
   cap = {
     name = "cap";
     email = "nixos_xasenw9@digitalpostkasten.de";
diff --git a/pkgs/by-name/typedb/package.nix b/pkgs/by-name/typedb/package.nix
new file mode 100644
index 000000000000..d282acc32071
--- /dev/null
+++ b/pkgs/by-name/typedb/package.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  protobuf,
+  lz4,
+  zlib,
+  zstd,
+  bzip2,
+  snappy,
+  testers,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "typedb";
+  version = "3.13.0";
+
+  src = fetchFromGitHub {
+    owner = "typedb";
+    repo = "typedb";
+    tag = finalAttrs.version;
+    hash = "sha256-wlu6WPLWfMvuk4cNTBNv7ugtlK3sU5r2DXuEHcaCk9o=";
+  };
+
+  cargoHash = "sha256-/sSNWMagtomilssh7aSRQtlqOWwyF89FVtDpY5D4T5A=";
+
+  nativeBuildInputs = [
+    pkg-config
+    # tonic-build (server/service/admin/proto) needs protoc at build time.
+    protobuf
+  ];
+
+  buildInputs = [
+    # RocksDB (storage) C++ compression dependencies. The `bindgen-runtime`
+    # feature uses pre-generated bindings, so no libclang is required.
+    lz4
+    zlib
+    zstd
+    bzip2
+    snappy
+  ];
+
+  PROTOC = "${protobuf}/bin/protoc";
+
+  # Unit suites only: lib/bins are hermetic, while the process-spawning
+  # integration suites (assembly, behaviour, crash recovery) need excluded
+  # infrastructure. Narrowed with evidence from remote builds.
+  doCheck = true;
+  checkFlags = [
+    "--locked"
+    "--lib"
+    "--bins"
+  ];
+
+  postInstall = ''
+    mv $out/bin/typedb_server_bin $out/bin/typedb-server
+    mkdir -p $out/share/typedb
+    cp $src/server/config.yml $out/share/typedb/config.yml.example
+  '';
+
+  passthru.tests.version = testers.testVersion {
+    package = finalAttrs.finalPackage;
+    command = "typedb-server --version";
+    version = finalAttrs.version;
+  };
+
+  meta = {
+    description = "Strongly-typed database with a rich and logical type system";
+    homepage = "https://typedb.com";
+    license = lib.licenses.mpl20;
+    mainProgram = "typedb-server";
+    maintainers = with lib.maintainers; [ caniko ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+  };
+})
