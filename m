From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] postgresqlPackages.pg_search: 0.24.3 -> 0.25.10
Date: Sun, 27 Sep 2026 20:50:33 +0000
Message-ID: <567639.patch.ac25804203cc@nixpkgs.nixlore.dev>
In-Reply-To: <567639@nixpkgs.nixlore.dev>
References: <567639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567639/commits/ac25804203ccd857763bcde0962033610d663723
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/servers/sql/postgresql/ext/pg_search.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/pg_search.nix b/pkgs/servers/sql/postgresql/ext/pg_search.nix
index 4b047cc49e85..7b7a24fcac1d 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_search.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_search.nix
@@ -1,26 +1,28 @@
 {
   buildPgrxExtension,
-  cargo-pgrx_0_18_0,
+  cargo-pgrx_0_19_0,
   fetchFromGitHub,
   fetchurl,
   lib,
   nix-update-script,
+  openblas,
   pkg-config,
   postgresql,
+  stdenv,
 }:
 
 buildPgrxExtension (finalAttrs: {
   pname = "pg_search";
-  version = "0.24.3";
+  version = "0.25.10";
 
   src = fetchFromGitHub {
     owner = "paradedb";
     repo = "paradedb";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3EdI8Xq5RGs5pPvAKau15bHrxmpZlWBfjjF6ll1tKlQ=";
+    hash = "sha256-uBOAHkyCfK8/wTHJaYepnExtp18oxFywuCmS2UiPkVU=";
   };
 
-  cargoHash = "sha256-t4haR9bWrv+9qdjw1uc1+7FxyS+W2+hmWI9sYWkBOLE=";
+  cargoHash = "sha256-c51OzNMeOpVObDbMCSKotzWajUA/teQBtGCavwCIFCQ=";
 
   inherit postgresql;
 
@@ -74,7 +76,7 @@ buildPgrxExtension (finalAttrs: {
   # To determinate which version of cargo-pgrx to use, consult the project's main Cargo.toml:
   # https://github.com/paradedb/paradedb/tree/${version}/Cargo.toml
   # In that file, check the version of pgrx and pgrx-tests under workspace.dependencies
-  cargo-pgrx = cargo-pgrx_0_18_0;
+  cargo-pgrx = cargo-pgrx_0_19_0;
 
   cargoPgrxFlags = [
     "--package"
@@ -85,6 +87,8 @@ buildPgrxExtension (finalAttrs: {
     pkg-config
   ];
 
+  buildInputs = lib.optionals (!stdenv.hostPlatform.isDarwin) [ openblas ];
+
   # pgrx tests try to install the extension into postgresql nix store
   doCheck = false;
 
