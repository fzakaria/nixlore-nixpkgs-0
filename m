From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] ncps: use standard finalAttrs pattern
Date: Sun, 15 Feb 2026 13:45:31 +0000
Message-ID: <490669.patch.c0ef87b7042a@nixpkgs.nixlore.dev>
In-Reply-To: <490669@nixpkgs.nixlore.dev>
References: <490669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490669/commits/c0ef87b7042a2839ba6bd3652bd94b1d4e17e272
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nc/ncps/package.nix | 164 +++++++++++++++----------------
 1 file changed, 81 insertions(+), 83 deletions(-)

diff --git a/pkgs/by-name/nc/ncps/package.nix b/pkgs/by-name/nc/ncps/package.nix
index c364f89ddd84..c258b2dcb0e3 100644
--- a/pkgs/by-name/nc/ncps/package.nix
+++ b/pkgs/by-name/nc/ncps/package.nix
@@ -20,95 +20,93 @@ let
   dbmate-real = writeShellScriptBin "dbmate.real" ''
     exec ${dbmate}/bin/dbmate "$@"
   '';
+in
+buildGoModule (finalAttrs: {
+  pname = "ncps";
+  version = "0.8.5";
+
+  src = fetchFromGitHub {
+    owner = "kalbasit";
+    repo = "ncps";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-0kQ2DTnBil7eSP/eSwLVqw/UyIwBMFtmKAeLCi64Fr8=";
+  };
 
-  finalAttrs = {
-    pname = "ncps";
-    version = "0.8.5";
-
-    src = fetchFromGitHub {
-      owner = "kalbasit";
-      repo = "ncps";
-      tag = "v${finalAttrs.version}";
-      hash = "sha256-0kQ2DTnBil7eSP/eSwLVqw/UyIwBMFtmKAeLCi64Fr8=";
-    };
-
-    vendorHash = "sha256-AcgC+zTS3eVsbcs0jim4zDBGc3lIjwPbdVT7/KQ9Lkc=";
-
-    ldflags = [
-      "-X github.com/kalbasit/ncps/pkg/ncps.Version=v${finalAttrs.version}"
-    ];
-
-    subPackages = [ "." ];
-
-    nativeBuildInputs = [
-      curl # used for checking MinIO health check
-      dbmate # used for testing
-      jq # used for testing by the init-minio
-      mariadb # MySQL/MariaDB for integration tests
-      minio # S3-compatible storage for integration tests
-      minio-client # mc CLI for MinIO setup
-      postgresql # PostgreSQL for integration tests
-      python3 # used for generating the ports
-      redis # Redis for distributed locking integration tests
-      makeWrapper # For wrapping dbmate.
-    ];
-
-    postInstall = ''
-      mkdir -p $out/share/ncps
-      cp -r db $out/share/ncps/db
-
-      makeWrapper ${finalAttrs.passthru.dbmate-wrapper}/bin/dbmate-wrapper \
-        $out/bin/dbmate-ncps \
-        --prefix PATH : ${dbmate-real}/bin \
-        --set NCPS_DB_MIGRATIONS_DIR $out/share/ncps/db/migrations
-    '';
-
-    doCheck = true;
-
-    checkFlags = [ "-race" ];
-
-    # pre and post checks
-    preCheck = ''
-      # Set up cleanup trap to ensure background processes are killed even if tests fail
-      cleanup() {
-        source $src/nix/packages/ncps/post-check-minio.sh
-        source $src/nix/packages/ncps/post-check-mysql.sh
-        source $src/nix/packages/ncps/post-check-postgres.sh
-        source $src/nix/packages/ncps/post-check-redis.sh
-      }
-      trap cleanup EXIT
-
-      source $src/nix/packages/ncps/pre-check-minio.sh
-      source $src/nix/packages/ncps/pre-check-mysql.sh
-      source $src/nix/packages/ncps/pre-check-postgres.sh
-      source $src/nix/packages/ncps/pre-check-redis.sh
-    '';
+  vendorHash = "sha256-AcgC+zTS3eVsbcs0jim4zDBGc3lIjwPbdVT7/KQ9Lkc=";
+
+  ldflags = [
+    "-X github.com/kalbasit/ncps/pkg/ncps.Version=v${finalAttrs.version}"
+  ];
+
+  subPackages = [ "." ];
+
+  nativeBuildInputs = [
+    curl # used for checking MinIO health check
+    dbmate # used for testing
+    jq # used for testing by the init-minio
+    mariadb # MySQL/MariaDB for integration tests
+    minio # S3-compatible storage for integration tests
+    minio-client # mc CLI for MinIO setup
+    postgresql # PostgreSQL for integration tests
+    python3 # used for generating the ports
+    redis # Redis for distributed locking integration tests
+    makeWrapper # For wrapping dbmate.
+  ];
+
+  postInstall = ''
+    mkdir -p $out/share/ncps
+    cp -r db $out/share/ncps/db
+
+    makeWrapper ${finalAttrs.passthru.dbmate-wrapper}/bin/dbmate-wrapper \
+      $out/bin/dbmate-ncps \
+      --prefix PATH : ${dbmate-real}/bin \
+      --set NCPS_DB_MIGRATIONS_DIR $out/share/ncps/db/migrations
+  '';
 
-    passthru = {
-      dbmate-wrapper = buildGoModule {
-        pname = "ncps-dbmate-wrapper";
-        inherit (finalAttrs) version;
+  doCheck = true;
+
+  checkFlags = [ "-race" ];
+
+  # pre and post checks
+  preCheck = ''
+    # Set up cleanup trap to ensure background processes are killed even if tests fail
+    cleanup() {
+      source $src/nix/packages/ncps/post-check-minio.sh
+      source $src/nix/packages/ncps/post-check-mysql.sh
+      source $src/nix/packages/ncps/post-check-postgres.sh
+      source $src/nix/packages/ncps/post-check-redis.sh
+    }
+    trap cleanup EXIT
+
+    source $src/nix/packages/ncps/pre-check-minio.sh
+    source $src/nix/packages/ncps/pre-check-mysql.sh
+    source $src/nix/packages/ncps/pre-check-postgres.sh
+    source $src/nix/packages/ncps/pre-check-redis.sh
+  '';
 
-        src = "${finalAttrs.src}/nix/dbmate-wrapper/src";
+  passthru = {
+    dbmate-wrapper = buildGoModule {
+      pname = "ncps-dbmate-wrapper";
+      inherit (finalAttrs) version;
 
-        vendorHash = null;
+      src = "${finalAttrs.src}/nix/dbmate-wrapper/src";
 
-        subPackages = [ "." ];
-      };
+      vendorHash = null;
 
-      updateScript = nix-update-script { };
+      subPackages = [ "." ];
     };
 
-    meta = {
-      description = "Nix binary cache proxy service";
-      homepage = "https://github.com/kalbasit/ncps";
-      license = lib.licenses.mit;
-      mainProgram = "ncps";
-      maintainers = with lib.maintainers; [
-        kalbasit
-        aciceri
-      ];
-    };
+    updateScript = nix-update-script { };
   };
-in
-buildGoModule finalAttrs
+
+  meta = {
+    description = "Nix binary cache proxy service";
+    homepage = "https://github.com/kalbasit/ncps";
+    license = lib.licenses.mit;
+    mainProgram = "ncps";
+    maintainers = with lib.maintainers; [
+      kalbasit
+      aciceri
+    ];
+  };
+})
