From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/19] typedb packages: full-tree protocol path patch; console protoc and unit scope
Date: Sat, 19 Sep 2026 23:13:16 +0000
Message-ID: <565068.patch.c2032239cbe5@nixpkgs.nixlore.dev>
In-Reply-To: <565068@nixpkgs.nixlore.dev>
References: <565068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565068/commits/c2032239cbe59a11147773ea37f9a282324173ad
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/typedb-console/package.nix | 33 ++++++++++++++++++++--
 pkgs/by-name/ty/typedb/package.nix         | 22 ++++++++++++++-
 2 files changed, 52 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ty/typedb-console/package.nix b/pkgs/by-name/ty/typedb-console/package.nix
index 4348d781a32b..c1b8bf5515dd 100644
--- a/pkgs/by-name/ty/typedb-console/package.nix
+++ b/pkgs/by-name/ty/typedb-console/package.nix
@@ -2,8 +2,18 @@
   lib,
   rustPlatform,
   fetchgit,
+  protobuf,
   testers,
 }:
+let
+  # Full protocol tree (same subdirectory-vendoring reason as the server
+  # package): the protocol build script compiles ../../proto/*.proto.
+  protocolFull = fetchgit {
+    url = "https://github.com/typedb/typedb-protocol.git";
+    rev = "cef7aaf8144b7534f47c9ca82db3fefc3b81d623";
+    hash = "sha256-6pSzWHMnTDtZm0jKgivikP8EWkD69ABTlsau8mf6tFg=";
+  };
+in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "typedb-console";
   version = "3.13.0";
@@ -19,10 +29,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
   };
 
   # Patched-lock vendor hash, harvested from the fixed-output mismatch on
-  # the reviewed revision (console has no build scripts, so subtree-copy
-  # vendoring is complete for it).
+  # the reviewed revision. The protocol git dep needs its full tree (see
+  # the server package); the rest is complete under subtree vendoring.
   cargoHash = "sha256-A1WntvJhv23aqovtSTx9XQ4EwUy4TwdjY/ZM1mfBUW4=";
 
+  nativeBuildInputs = [ protobuf ];
+  PROTOC = "${protobuf}/bin/protoc";
+
   # Upstream console-3.13.0 tag ships a Cargo.lock pinning typedb-driver
   # 3.12.0 while the manifests require 3.12.3, so --locked resolution fails
   # on the pristine tag. Refresh it with the canonical `cargo update`
@@ -31,6 +44,22 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # so the refresh also applies inside the vendor derivation.
   cargoPatches = [ ./lock-refresh.patch ];
 
+  # Same full-tree protocol patch as the server package (its build script
+  # reaches ../../proto). The lock updates offline; unit scope only, since
+  # the repo's integration tests need a running server.
+  postPatch = ''
+    cat >> Cargo.toml <<EOF
+    [patch."https://github.com/typedb/typedb-protocol"]
+    typedb-protocol = { path = "${protocolFull}/grpc/rust" }
+    EOF
+  '';
+
+  doCheck = true;
+  checkFlags = [
+    "--lib"
+    "--bins"
+  ];
+
   # This package ships the Console only (the task's "client"): the sibling
   # loader and typeql-check binaries stay in their own future packages.
   postInstall = ''
diff --git a/pkgs/by-name/ty/typedb/package.nix b/pkgs/by-name/ty/typedb/package.nix
index 8e2becfc04cc..e3f7ca4d0302 100644
--- a/pkgs/by-name/ty/typedb/package.nix
+++ b/pkgs/by-name/ty/typedb/package.nix
@@ -2,6 +2,7 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  fetchgit,
   pkg-config,
   protobuf,
   lz4,
@@ -11,6 +12,16 @@
   snappy,
   testers,
 }:
+let
+  # Full protocol tree: its build script compiles ../../proto/*.proto,
+  # which subdirectory vendoring drops. Patched in as a path dependency
+  # below; the vendored partial copy stays unused.
+  protocolFull = fetchgit {
+    url = "https://github.com/typedb/typedb-protocol.git";
+    rev = "0373c1ae106b1f68e80edb06c1b7375075fe62e2";
+    hash = "sha256-vP1UttrPyKzFnE6b3/b5sA+vyld29/sEP82E2+hChic=";
+  };
+in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "typedb";
   version = "3.13.0";
@@ -54,12 +65,21 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   PROTOC = "${protobuf}/bin/protoc";
 
+  # The git protocol dep cannot build from a subdirectory vendor copy, so
+  # it is patched to the full tree above. The lock therefore updates
+  # offline (path sources are local); --locked is not enforced.
+  postPatch = ''
+    cat >> Cargo.toml <<EOF
+    [patch."https://github.com/typedb/typedb-protocol"]
+    typedb-protocol = { path = "${protocolFull}/grpc/rust" }
+    EOF
+  '';
+
   # Unit suites only: lib/bins are hermetic, while the process-spawning
   # integration suites (assembly, behaviour, crash recovery) need excluded
   # infrastructure. Narrowed with evidence from remote builds.
   doCheck = true;
   checkFlags = [
-    "--locked"
     "--lib"
     "--bins"
   ];
