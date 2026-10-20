From: "Antonis Kotronakis" <mail@akotro.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spacetimedb: 2.10.2 -> 2.13.0
Date: Tue, 20 Oct 2026 12:27:41 +0000
Message-ID: <576381.patch.d37825d4c80f@nixpkgs.nixlore.dev>
In-Reply-To: <576381@nixpkgs.nixlore.dev>
References: <576381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576381/commits/d37825d4c80f0d8215cd3d0645ee86d5e53ebb4d
X-GitHub-Login: akotro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/clockworklabs/spacetimedb/compare/v2.10.2...v2.13.0
---
 pkgs/by-name/sp/spacetimedb/package.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sp/spacetimedb/package.nix b/pkgs/by-name/sp/spacetimedb/package.nix
index f04c6ce18c70..1acefa61e9b1 100644
--- a/pkgs/by-name/sp/spacetimedb/package.nix
+++ b/pkgs/by-name/sp/spacetimedb/package.nix
@@ -13,19 +13,26 @@
   },
   nix-update-script,
   writableTmpDirAsHomeHook,
+  coreutils,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "spacetimedb";
-  version = "2.10.2";
+  version = "2.13.0";
 
   src = fetchFromGitHub {
     owner = "clockworklabs";
     repo = "spacetimedb";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9kWIeDCi1wNGsUy5o2MwuKUjdNbPIdt8jatYkkgDIPQ=";
+    hash = "sha256-doQDxT9pj4W+rw3Mz6xJE0xh8g9cd3LRJKy/0Y6QYys=";
   };
 
-  cargoHash = "sha256-yCNd7FLh8dDMv/x14Sv89uya2Gx4yMS+AYZlnI2AyJk=";
+  cargoHash = "sha256-buuclAd+sA8mS1Wy9XVuNROl36/FxICvicAWk8by91c=";
+
+  postPatch = ''
+    substituteInPlace crates/cli/src/schema_extract/tests.rs \
+      --replace-fail /bin/cat ${coreutils}/bin/cat \
+      --replace-fail /usr/bin/head ${coreutils}/bin/head
+  '';
 
   nativeBuildInputs = [
     pkg-config
