From: "Wael Nasreddine" <wael.nasreddine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ncps: 0.9.4 -> 0.10.0
Date: Tue, 09 Jun 2026 04:26:35 +0000
Message-ID: <529765.patch.8dea375ea8d3@nixpkgs.nixlore.dev>
In-Reply-To: <529765@nixpkgs.nixlore.dev>
References: <529765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529765/commits/8dea375ea8d32e994799164397b45dc2785cdd9d
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nc/ncps/package.nix | 48 ++++++--------------------------
 1 file changed, 8 insertions(+), 40 deletions(-)

diff --git a/pkgs/by-name/nc/ncps/package.nix b/pkgs/by-name/nc/ncps/package.nix
index 64504708f140..88ad808bba53 100644
--- a/pkgs/by-name/nc/ncps/package.nix
+++ b/pkgs/by-name/nc/ncps/package.nix
@@ -1,51 +1,43 @@
 {
   buildGoModule,
-  curl,
-  dbmate,
   fetchFromGitHub,
-  jq,
   lib,
   makeWrapper,
   nix-update-script,
   nixosTests,
-  python3,
-  writeShellScriptBin,
   xz,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "ncps";
-  version = "0.9.4";
+  version = "0.10.0";
 
   src = fetchFromGitHub {
     owner = "kalbasit";
     repo = "ncps";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VPcX9gLXnTrap6HHU+08QdTBbT2oaNA2C9WY0e/FVoc=";
+    hash = "sha256-vVXToN08gT0qUzwfPo8s6nGstd3t9I1fi3lLT50ipLw=";
   };
 
-  vendorHash = "sha256-PpHSkD7+csPfUXoYRuKhBm1iBtTSwJhOxuW/4ayv9hY=";
+  vendorHash = "sha256-IKw5st7RwQJul503QopRoc9UYKHR6tzQyXhZV6r/Lj4=";
 
   ldflags = [
     "-X github.com/kalbasit/ncps/pkg/ncps.Version=v${finalAttrs.version}"
   ];
 
-  excludedPackages = [
-    "nix/dbmate-wrapper/src"
-    "nix/gen-db-wrappers/src"
-  ];
+  # The dev tooling under cmd/ (ent-lint, generate-migrations, atlas-sum-check)
+  # are all `package main`; exclude them so they are neither built as stray
+  # binaries nor run during the check phase. The ncps binary lives at the repo
+  # root, so it is unaffected.
+  excludedPackages = [ "cmd" ];
 
   buildInputs = [ xz ];
 
   nativeBuildInputs = [
     makeWrapper # used for wrapping the binary so it can always find the xz binary
-    dbmate # used for testing
   ];
 
   postInstall = ''
-    mkdir -p $out/share/ncps
-    cp -r db $out/share/ncps/db
-
     # ncps makes use of xz for decompression as it's 3-5x faster than
     # using the native Go implementation of xz. By wrapping ncps, and
     # setting the XZ_BINARY_PATH environment variable, we ensure that
@@ -53,11 +45,6 @@ buildGoModule (finalAttrs: {
     # read by a flag in pkg/ncps and can be overriden by using calling
     # ncps with the --xz-binary-path flag.
     wrapProgram $out/bin/ncps --set XZ_BINARY_PATH ${lib.getExe' xz "xz"}
-
-    # Wrap the dbmate-wrapper and set the NCPS_DB_MIGRATIONS_DIR environment variable
-    makeWrapper ${finalAttrs.passthru.dbmate-wrapper}/bin/dbmate-wrapper \
-      $out/bin/dbmate-ncps \
-      --set NCPS_DB_MIGRATIONS_DIR $out/share/ncps/db/migrations
   '';
 
   doCheck = true;
@@ -65,25 +52,6 @@ buildGoModule (finalAttrs: {
   checkFlags = [ "-race" ];
 
   passthru = {
-    dbmate-wrapper = buildGoModule {
-      pname = "ncps-dbmate-wrapper";
-      inherit (finalAttrs) version;
-
-      src = "${finalAttrs.src}/nix/dbmate-wrapper/src";
-
-      vendorHash = null;
-
-      buildInputs = lib.singleton dbmate;
-      nativeBuildInputs = lib.singleton makeWrapper;
-
-      postInstall = ''
-        # the dbmate-wrapper needs access to the original dbmate executable, wrap it so it can find it correctly.
-        wrapProgram $out/bin/dbmate-wrapper --set DBMATE_BIN ${lib.getExe dbmate}
-      '';
-
-      subPackages = [ "." ];
-    };
-
     tests = {
       inherit (nixosTests)
         ncps
