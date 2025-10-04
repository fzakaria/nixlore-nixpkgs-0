From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 084/100] n98-magerun: remove
Date: Sat, 04 Oct 2025 14:59:17 +0000
Message-ID: <448555.patch.3d9947e3a1c8@nixpkgs.nixlore.dev>
In-Reply-To: <448555@nixpkgs.nixlore.dev>
References: <448555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448555/commits/3d9947e3a1c838e1d562ddb39ec425d32c150e37
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Newest version upstream tests against is PHP 8.1.
---
 pkgs/by-name/n9/n98-magerun/package.nix | 37 -------------------------
 pkgs/top-level/aliases.nix              |  1 +
 2 files changed, 1 insertion(+), 37 deletions(-)
 delete mode 100644 pkgs/by-name/n9/n98-magerun/package.nix

diff --git a/pkgs/by-name/n9/n98-magerun/package.nix b/pkgs/by-name/n9/n98-magerun/package.nix
deleted file mode 100644
index bd1c9aaf8b91..000000000000
--- a/pkgs/by-name/n9/n98-magerun/package.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  php81,
-  nix-update-script,
-}:
-
-php81.buildComposerProject2 (finalAttrs: {
-  pname = "n98-magerun";
-  version = "2.3.0";
-
-  src = fetchFromGitHub {
-    owner = "netz98";
-    repo = "n98-magerun";
-    tag = finalAttrs.version;
-    hash = "sha256-/RffdYgl2cs8mlq4vHtzUZ6j0viV8Ot/cB/cB1dstFM=";
-  };
-
-  vendorHash = "sha256-huYLbqJaxeSST2WGcSdk4gR3d3KWSkIK/6tzVpCw0oQ=";
-
-  passthru.updateScript = nix-update-script {
-    # Excludes 1.x versions from the Github tags list
-    extraArgs = [
-      "--version-regex"
-      "^(2\\.(.*))"
-    ];
-  };
-
-  meta = {
-    changelog = "https://magerun.net/category/magerun/";
-    description = "Swiss army knife for Magento1/OpenMage developers";
-    homepage = "https://magerun.net/";
-    license = lib.licenses.mit;
-    mainProgram = "n98-magerun";
-    teams = [ lib.teams.php ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 5b26bca0c40d..39bbd351dbe5 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1756,6 +1756,7 @@ mapAliases {
 
   ### N ###
 
+  n98-magerun = throw "n98-magerun doesn't support new PHP newer than 8.1"; # Added 2025-10-03
   namazu = throw "namazu has been removed, as it was broken"; # Added 2025-08-25
   nanoblogger = throw "nanoblogger has been removed as upstream stopped developement in 2013"; # Added 2025-09-10
   ncdu_2 = ncdu; # Added 2022-07-22
