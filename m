From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/19] fix by-name layout: typedb packages belong under pkgs/by-name/ty/
Date: Sat, 19 Sep 2026 23:13:09 +0000
Message-ID: <565068.patch.2ae96a5d98e4@nixpkgs.nixlore.dev>
In-Reply-To: <565068@nixpkgs.nixlore.dev>
References: <565068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565068/commits/2ae96a5d98e4121618742cda7e0a648e16ee5b4b
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/typedb-console/package.nix | 57 ++++++++++++++++
 pkgs/by-name/ty/typedb/package.nix         | 78 ++++++++++++++++++++++
 pkgs/by-name/typedb-console/package.nix    | 57 ----------------
 pkgs/by-name/typedb/package.nix            | 78 ----------------------
 4 files changed, 135 insertions(+), 135 deletions(-)
 create mode 100644 pkgs/by-name/ty/typedb-console/package.nix
 create mode 100644 pkgs/by-name/ty/typedb/package.nix
 delete mode 100644 pkgs/by-name/typedb-console/package.nix
 delete mode 100644 pkgs/by-name/typedb/package.nix

diff --git a/pkgs/by-name/ty/typedb-console/package.nix b/pkgs/by-name/ty/typedb-console/package.nix
new file mode 100644
index 000000000000..19875dc64f87
--- /dev/null
+++ b/pkgs/by-name/ty/typedb-console/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  rustPlatform,
+  fetchgit,
+  testers,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "typedb-console";
+  version = "3.13.0";
+
+  # fetchgit (not fetchFromGitHub): the repo's .gitattributes forces CRLF
+  # line endings on *.bat in GitHub-generated tarballs, which would change
+  # the nar hash depending on archive generation. A pinned-rev clone is
+  # byte-stable.
+  src = fetchgit {
+    url = "https://github.com/typedb/typedb-tools.git";
+    rev = "27547be8e39021dffd84c393185f4efcd049074c";
+    hash = "sha256-WOp5yKCK2hayW6NPKdJNLx+o+IiBBKAkR94AGdDbTCk=";
+  };
+
+  cargoHash = "sha256-G0+g5NJ6SJo3N5rsTVu7KQfCDQoz9NfENN4jeWH2MJI=";
+
+  # Upstream console-3.13.0 tag ships a Cargo.lock pinning typedb-driver
+  # 3.12.0 while the manifests require 3.12.3, so --locked resolution fails
+  # on the pristine tag. This is the same one-line refresh as upstream PR
+  # <typedb-tools lock refresh>; drop it once a release tag carries a
+  # current lock.
+  postPatch = ''
+    substituteInPlace Cargo.lock \
+      --replace-fail 'git+https://github.com/typedb/typedb-driver?tag=3.12.0#39db6731ba004c8c959cdb3b69a0f05a10793235' \
+      'git+https://github.com/typedb/typedb-driver?tag=3.12.3#f487d961884010ff305d4395c41e80fa620251c6'
+  '';
+
+  # This package ships the Console only (the task's "client"): the sibling
+  # loader and typeql-check binaries stay in their own future packages.
+  postInstall = ''
+    rm -f $out/bin/typedb-loader $out/bin/typeql-check
+  '';
+
+  passthru.tests.version = testers.testVersion {
+    package = finalAttrs.finalPackage;
+    command = "typedb-console --version";
+    version = finalAttrs.version;
+  };
+
+  meta = {
+    description = "Command-line client (Console) for TypeDB";
+    homepage = "https://typedb.com";
+    license = lib.licenses.mpl20;
+    mainProgram = "typedb-console";
+    maintainers = with lib.maintainers; [ caniko ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+  };
+})
diff --git a/pkgs/by-name/ty/typedb/package.nix b/pkgs/by-name/ty/typedb/package.nix
new file mode 100644
index 000000000000..d282acc32071
--- /dev/null
+++ b/pkgs/by-name/ty/typedb/package.nix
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
diff --git a/pkgs/by-name/typedb-console/package.nix b/pkgs/by-name/typedb-console/package.nix
deleted file mode 100644
index 19875dc64f87..000000000000
--- a/pkgs/by-name/typedb-console/package.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchgit,
-  testers,
-}:
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "typedb-console";
-  version = "3.13.0";
-
-  # fetchgit (not fetchFromGitHub): the repo's .gitattributes forces CRLF
-  # line endings on *.bat in GitHub-generated tarballs, which would change
-  # the nar hash depending on archive generation. A pinned-rev clone is
-  # byte-stable.
-  src = fetchgit {
-    url = "https://github.com/typedb/typedb-tools.git";
-    rev = "27547be8e39021dffd84c393185f4efcd049074c";
-    hash = "sha256-WOp5yKCK2hayW6NPKdJNLx+o+IiBBKAkR94AGdDbTCk=";
-  };
-
-  cargoHash = "sha256-G0+g5NJ6SJo3N5rsTVu7KQfCDQoz9NfENN4jeWH2MJI=";
-
-  # Upstream console-3.13.0 tag ships a Cargo.lock pinning typedb-driver
-  # 3.12.0 while the manifests require 3.12.3, so --locked resolution fails
-  # on the pristine tag. This is the same one-line refresh as upstream PR
-  # <typedb-tools lock refresh>; drop it once a release tag carries a
-  # current lock.
-  postPatch = ''
-    substituteInPlace Cargo.lock \
-      --replace-fail 'git+https://github.com/typedb/typedb-driver?tag=3.12.0#39db6731ba004c8c959cdb3b69a0f05a10793235' \
-      'git+https://github.com/typedb/typedb-driver?tag=3.12.3#f487d961884010ff305d4395c41e80fa620251c6'
-  '';
-
-  # This package ships the Console only (the task's "client"): the sibling
-  # loader and typeql-check binaries stay in their own future packages.
-  postInstall = ''
-    rm -f $out/bin/typedb-loader $out/bin/typeql-check
-  '';
-
-  passthru.tests.version = testers.testVersion {
-    package = finalAttrs.finalPackage;
-    command = "typedb-console --version";
-    version = finalAttrs.version;
-  };
-
-  meta = {
-    description = "Command-line client (Console) for TypeDB";
-    homepage = "https://typedb.com";
-    license = lib.licenses.mpl20;
-    mainProgram = "typedb-console";
-    maintainers = with lib.maintainers; [ caniko ];
-    platforms = [
-      "x86_64-linux"
-      "aarch64-linux"
-    ];
-  };
-})
diff --git a/pkgs/by-name/typedb/package.nix b/pkgs/by-name/typedb/package.nix
deleted file mode 100644
index d282acc32071..000000000000
--- a/pkgs/by-name/typedb/package.nix
+++ /dev/null
@@ -1,78 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchFromGitHub,
-  pkg-config,
-  protobuf,
-  lz4,
-  zlib,
-  zstd,
-  bzip2,
-  snappy,
-  testers,
-}:
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "typedb";
-  version = "3.13.0";
-
-  src = fetchFromGitHub {
-    owner = "typedb";
-    repo = "typedb";
-    tag = finalAttrs.version;
-    hash = "sha256-wlu6WPLWfMvuk4cNTBNv7ugtlK3sU5r2DXuEHcaCk9o=";
-  };
-
-  cargoHash = "sha256-/sSNWMagtomilssh7aSRQtlqOWwyF89FVtDpY5D4T5A=";
-
-  nativeBuildInputs = [
-    pkg-config
-    # tonic-build (server/service/admin/proto) needs protoc at build time.
-    protobuf
-  ];
-
-  buildInputs = [
-    # RocksDB (storage) C++ compression dependencies. The `bindgen-runtime`
-    # feature uses pre-generated bindings, so no libclang is required.
-    lz4
-    zlib
-    zstd
-    bzip2
-    snappy
-  ];
-
-  PROTOC = "${protobuf}/bin/protoc";
-
-  # Unit suites only: lib/bins are hermetic, while the process-spawning
-  # integration suites (assembly, behaviour, crash recovery) need excluded
-  # infrastructure. Narrowed with evidence from remote builds.
-  doCheck = true;
-  checkFlags = [
-    "--locked"
-    "--lib"
-    "--bins"
-  ];
-
-  postInstall = ''
-    mv $out/bin/typedb_server_bin $out/bin/typedb-server
-    mkdir -p $out/share/typedb
-    cp $src/server/config.yml $out/share/typedb/config.yml.example
-  '';
-
-  passthru.tests.version = testers.testVersion {
-    package = finalAttrs.finalPackage;
-    command = "typedb-server --version";
-    version = finalAttrs.version;
-  };
-
-  meta = {
-    description = "Strongly-typed database with a rich and logical type system";
-    homepage = "https://typedb.com";
-    license = lib.licenses.mpl20;
-    mainProgram = "typedb-server";
-    maintainers = with lib.maintainers; [ caniko ];
-    platforms = [
-      "x86_64-linux"
-      "aarch64-linux"
-    ];
-  };
-})
