From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] garage_1: drop
Date: Sat, 28 Nov 2026 16:01:18 +0000
Message-ID: <594618.patch.116ce4e483d5@nixpkgs.nixlore.dev>
In-Reply-To: <594618@nixpkgs.nixlore.dev>
References: <594618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594618/commits/116ce4e483d516638208f0658b494d7fd1046932
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/garage_1/package.nix | 80 ----------------------------
 pkgs/top-level/aliases.nix           |  1 +
 2 files changed, 1 insertion(+), 80 deletions(-)
 delete mode 100644 pkgs/by-name/ga/garage_1/package.nix

diff --git a/pkgs/by-name/ga/garage_1/package.nix b/pkgs/by-name/ga/garage_1/package.nix
deleted file mode 100644
index 32b8c41c5f56..000000000000
--- a/pkgs/by-name/ga/garage_1/package.nix
+++ /dev/null
@@ -1,80 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchFromGitea,
-  libsodium,
-  pkg-config,
-  protobuf,
-  sqlite,
-  zstd,
-  cacert,
-}:
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "garage";
-  version = "1.3.1";
-
-  src = fetchFromGitea {
-    domain = "git.deuxfleurs.fr";
-    owner = "Deuxfleurs";
-    repo = "garage";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-wkCnJmbulnhzwHvzdpzh9MRceOzmPdhOogffwhqNGPg=";
-  };
-
-  cargoHash = "sha256-jfYe2A6zkVgTLrWBDbahICSKCRO3FwsBPNSVFapH0Rs=";
-
-  nativeBuildInputs = [
-    protobuf
-    pkg-config
-  ];
-
-  buildInputs = [
-    libsodium
-    sqlite
-    zstd
-  ];
-
-  checkInputs = [
-    cacert
-  ];
-
-  __darwinAllowLocalNetworking = true;
-
-  env = {
-    SODIUM_USE_PKG_CONFIG = true;
-    LIBSQLITE3_SYS_USE_PKG_CONFIG = true;
-    ZSTD_SYS_USE_PKG_CONFIG = true;
-  };
-
-  buildNoDefaultFeatures = true;
-  buildFeatures = [
-    "system-libs"
-    "consul-discovery"
-    "fjall"
-    "journald"
-    "k2v"
-    "kubernetes-discovery"
-    "lmdb"
-    "metrics"
-    "sqlite"
-    "syslog"
-    "telemetry-otlp"
-  ];
-
-  meta = {
-    description = "S3-compatible object store for small self-hosted geo-distributed deployments";
-    changelog = "https://git.deuxfleurs.fr/Deuxfleurs/garage/releases/tag/${finalAttrs.src.tag}";
-    homepage = "https://garagehq.deuxfleurs.fr";
-    license = lib.licenses.agpl3Only;
-    maintainers = with lib.maintainers; [
-      nickcao
-      _0x4A6F
-      teutat3s
-      herbetom
-      anish
-    ];
-    knownVulnerabilities = [ "Garage version ${finalAttrs.version} is EOL" ];
-    mainProgram = "garage";
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index ff461299e2a4..37efbf925a16 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1025,6 +1025,7 @@ mapAliases {
   garage_0_8_7 = throw "'garage_0_8_7' has been removed as it is unmaintained upstream"; # Added 2025-06-23
   garage_0_9 = throw "'garage_0_9' has been removed as it is unmaintained upstream"; # Added 2025-09-16
   garage_0_9_4 = throw "'garage_0_9_4' has been removed as it is unmaintained upstream"; # Added 2025-09-16
+  garage_1 = throw "'garage_1' has been removed as this version has reached its end of life. Please migrate to garage_2: https://garagehq.deuxfleurs.fr/documentation/working-documents/migration-2/"; # Added 2026-11-28
   garage_1_2_0 = throw "'garage_1_2_0' has been removed. Use 'garage_1' instead."; # Added 2025-09-16
   garage_1_x = warnAlias "'garage_1_x' has been renamed to 'garage_1'" garage_1; # Added 2025-06-23
   garage_2_0_0 = throw "'garage_2_0_0' has been removed. Use 'garage_2' instead."; # Added 2025-09-16
