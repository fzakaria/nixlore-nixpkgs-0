From: "Matthias Ahouansou" <matthias@ahouansou.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matrix-conduit: 0.10.15 -> 0.10.16
Date: Tue, 10 Nov 2026 21:27:42 +0000
Message-ID: <586417.patch.bc343390fb03@nixpkgs.nixlore.dev>
In-Reply-To: <586417@nixpkgs.nixlore.dev>
References: <586417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586417/commits/bc343390fb0362ab2087d9908bf0d8abbc8dc152
X-GitHub-Login: Kladki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/famedly/conduit/-/compare/v0.10.15...v0.10.16
---
 pkgs/by-name/ma/matrix-conduit/package.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ma/matrix-conduit/package.nix b/pkgs/by-name/ma/matrix-conduit/package.nix
index ca1a04388ff1..e50f5b23fa5c 100644
--- a/pkgs/by-name/ma/matrix-conduit/package.nix
+++ b/pkgs/by-name/ma/matrix-conduit/package.nix
@@ -7,20 +7,21 @@
   nixosTests,
   rocksdb,
   rust-jemalloc-sys,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "matrix-conduit";
-  version = "0.10.15";
+  version = "0.10.16";
 
   src = fetchFromGitLab {
     owner = "famedly";
     repo = "conduit";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bwe7lycOvEt9YCkDIeHctHpl5KZbHnSvvLG9lFAHEXs=";
+    hash = "sha256-9kTxYP6dtFcn2oZ2uxQqwwamZ9hEYwR0UGah9zw3v7s=";
   };
 
-  cargoHash = "sha256-9p8aC4pqxjuA+0EDlsv5QSwjU2QxE3mqu5ZwLpbZ2nY=";
+  cargoHash = "sha256-LQ/QazlmYmBiq5UX0AkMZZ3GKMFtOsoDaTxlV1DfzGc=";
 
   # Conduit enables rusqlite's bundled feature by default, but we'd rather use our copy of SQLite.
   preBuild = ''
@@ -46,8 +47,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   doCheck = true;
 
-  passthru.tests = {
-    inherit (nixosTests) matrix-conduit;
+  passthru = {
+    updateScript = nix-update-script { };
+
+    tests = {
+      inherit (nixosTests) matrix-conduit;
+    };
   };
 
   meta = {
