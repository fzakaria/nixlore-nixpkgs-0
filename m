From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.css-inline: add update script
Date: Sat, 17 Oct 2026 15:14:07 +0000
Message-ID: <575298.patch.a469e0d79957@nixpkgs.nixlore.dev>
In-Reply-To: <575298@nixpkgs.nixlore.dev>
References: <575298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575298/commits/a469e0d79957779cb7fdabb38cb541e25991ed65
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/css-inline/default.nix     | 41 ++++++++++++++++++-
 1 file changed, 39 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/css-inline/default.nix b/pkgs/development/python-modules/css-inline/default.nix
index 5df301e54299..bcfc0564b0df 100644
--- a/pkgs/development/python-modules/css-inline/default.nix
+++ b/pkgs/development/python-modules/css-inline/default.nix
@@ -13,6 +13,13 @@
   # tests
   pytestCheckHook,
   hypothesis,
+
+  # updater
+  cargo,
+  common-updater-scripts,
+  gitMinimal,
+  nix-update,
+  writeShellApplication,
 }:
 
 buildPythonPackage rec {
@@ -35,8 +42,6 @@ buildPythonPackage rec {
     rm .cargo/config.toml
   '';
 
-  # call `cargo build --release` in bindings/python and copy the
-  # resulting lock file
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
     postPatch = ''
@@ -72,6 +77,38 @@ buildPythonPackage rec {
     "test_invalid_href"
   ];
 
+  passthru.updateScript = lib.getExe (writeShellApplication {
+    name = "css-inline-updater";
+    runtimeInputs = [
+      cargo
+      common-updater-scripts
+      gitMinimal
+      nix-update
+    ];
+    text = ''
+      TAG="$(list-git-tags --url=https://github.com/Stranger6667/css-inline | \
+        grep "^python" | \
+        sort --version-sort | \
+        tail --lines 1)"
+      VERSION="''${TAG//python-v/}"
+      REPO_ROOT="$(git rev-parse --show-toplevel)"
+      PKG_DIR="$REPO_ROOT/pkgs/development/python-modules/css-inline"
+
+      (
+        cd "$(mktemp -d)"
+        git clone "${src.gitRepoUrl}" .
+        git checkout "$TAG"
+        pushd crates/css-inline-python
+        rm -rf .cargo # unstable build std
+        cargo generate-lockfile --manifest-path ./Cargo.toml
+        popd
+        cp Cargo.lock "$PKG_DIR/"
+      )
+
+      nix-update --version="$VERSION" python3Packages.css-inline
+    '';
+  });
+
   meta = {
     description = "Inline CSS into style attributes";
     homepage = "https://github.com/Stranger6667/css-inline";
