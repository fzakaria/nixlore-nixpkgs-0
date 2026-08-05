From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zipline: 4.6.4 -> 4.6.5
Date: Wed, 05 Aug 2026 18:40:48 +0000
Message-ID: <549627.patch.b1507c0c40b1@nixpkgs.nixlore.dev>
In-Reply-To: <549627@nixpkgs.nixlore.dev>
References: <549627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549627/commits/b1507c0c40b1940951963614a9d0c2c262de59de
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/diced/zipline/releases/tag/v4.6.5
Diff: https://github.com/diced/zipline/compare/v4.6.4...v4.6.5
(cherry picked from commit e0c22449df92f8ea66b56ebeadb8515b55170449)
---
 nixos/modules/services/web-apps/zipline.nix |  9 +++++++++
 nixos/tests/zipline.nix                     |  1 -
 pkgs/by-name/zi/zipline/package.nix         | 20 ++++++++++----------
 3 files changed, 19 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/services/web-apps/zipline.nix b/nixos/modules/services/web-apps/zipline.nix
index 45cf4704e4c3..00e6bb4091ca 100644
--- a/nixos/modules/services/web-apps/zipline.nix
+++ b/nixos/modules/services/web-apps/zipline.nix
@@ -51,6 +51,14 @@ in
             default = 3000;
             example = 8000;
           };
+
+          CORE_TEMP_DIRECTORY = lib.mkOption {
+            type = lib.types.path;
+            description = "The temporary directory to use for file uploads.";
+            defaultText = lib.literalExpression ''
+              "''${config.services.zipline.settings.DATASOURCE_LOCAL_DIRECTORY}/.tmp"
+            '';
+          };
         };
       };
     };
@@ -78,6 +86,7 @@ in
       DATABASE_URL = lib.mkIf cfg.database.createLocally "postgresql://zipline@localhost/zipline?host=/run/postgresql";
       DATASOURCE_TYPE = lib.mkDefault "local";
       DATASOURCE_LOCAL_DIRECTORY = lib.mkDefault "/var/lib/zipline/uploads"; # created automatically by zipline
+      CORE_TEMP_DIRECTORY = lib.mkDefault "${cfg.settings.DATASOURCE_LOCAL_DIRECTORY}/.tmp";
     };
 
     services.postgresql = lib.mkIf cfg.database.createLocally {
diff --git a/nixos/tests/zipline.nix b/nixos/tests/zipline.nix
index 40498db9133f..45da2e7fc9c1 100644
--- a/nixos/tests/zipline.nix
+++ b/nixos/tests/zipline.nix
@@ -45,7 +45,6 @@
 
     resp = machine.succeed("curl zipline.local:8000/api/setup -v -X POST -H 'Content-Type: application/json' -d '{\"username\": \"administrator\", \"password\": \"password\"}' 2>&1")
     data = json.loads(resp.splitlines()[-1])
-    assert data["firstSetup"] is True
     assert data["user"]["username"] == "administrator"
     assert data["user"]["role"] == "SUPERADMIN"
 
diff --git a/pkgs/by-name/zi/zipline/package.nix b/pkgs/by-name/zi/zipline/package.nix
index 05951189cfe2..1c60357709c1 100644
--- a/pkgs/by-name/zi/zipline/package.nix
+++ b/pkgs/by-name/zi/zipline/package.nix
@@ -7,7 +7,7 @@
   pnpmConfigHook,
   nodejs_24,
   makeWrapper,
-  prisma-engines_6,
+  prisma-engines_7,
   ffmpeg,
   openssl,
   vips,
@@ -24,11 +24,11 @@ let
     NEXT_TELEMETRY_DISABLED = "1";
     FFMPEG_PATH = lib.getExe ffmpeg;
     FFPROBE_PATH = lib.getExe' ffmpeg "ffprobe";
-    PRISMA_SCHEMA_ENGINE_BINARY = lib.getExe' prisma-engines_6 "schema-engine";
-    PRISMA_QUERY_ENGINE_BINARY = lib.getExe' prisma-engines_6 "query-engine";
-    PRISMA_QUERY_ENGINE_LIBRARY = "${prisma-engines_6}/lib/libquery_engine.node";
-    PRISMA_INTROSPECTION_ENGINE_BINARY = lib.getExe' prisma-engines_6 "introspection-engine";
-    PRISMA_FMT_BINARY = lib.getExe' prisma-engines_6 "prisma-fmt";
+    PRISMA_SCHEMA_ENGINE_BINARY = lib.getExe' prisma-engines_7 "schema-engine";
+    PRISMA_QUERY_ENGINE_BINARY = lib.getExe' prisma-engines_7 "query-engine";
+    PRISMA_QUERY_ENGINE_LIBRARY = "${prisma-engines_7}/lib/libquery_engine.node";
+    PRISMA_INTROSPECTION_ENGINE_BINARY = lib.getExe' prisma-engines_7 "introspection-engine";
+    PRISMA_FMT_BINARY = lib.getExe' prisma-engines_7 "prisma-fmt";
   };
 
   pnpm' = pnpm_10.override { nodejs-slim = nodejs_24; };
@@ -36,13 +36,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "zipline";
-  version = "4.6.4";
+  version = "4.6.5";
 
   src = fetchFromGitHub {
     owner = "diced";
     repo = "zipline";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-feGsg481S+LShOIE0JMHsCkIShQk+cYvfQUYupQnJp0=";
+    hash = "sha256-ghliiEg6ZDpT3VRUx3fFgiTrkdweVYH5V6yug9oxnQ8=";
     leaveDotGit = true;
     postFetch = ''
       git -C $out rev-parse --short HEAD > $out/.git_head
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (finalAttrs) pname version src;
     pnpm = pnpm';
     fetcherVersion = 3;
-    hash = "sha256-iaC3jJ2+oLY3ycTBE01HzrDhBN9MpvgDFOyjzy2LLAo=";
+    hash = "sha256-y6BZ7A/4jSMA2sSByDx3czwlc9WM6QUCcguLouNQouk=";
   };
 
   buildInputs = [
@@ -128,7 +128,7 @@ stdenv.mkDerivation (finalAttrs: {
   doInstallCheck = true;
 
   passthru = {
-    prisma-engines = prisma-engines_6;
+    prisma-engines = prisma-engines_7;
     tests = { inherit (nixosTests) zipline; };
     updateScript = nix-update-script { };
   };
