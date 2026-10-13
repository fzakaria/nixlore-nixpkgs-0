From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lasuite-meet: 1.31.0 -> 1.35.0
Date: Tue, 13 Oct 2026 08:47:43 +0000
Message-ID: <573532.patch.1368b9deb132@nixpkgs.nixlore.dev>
In-Reply-To: <573532@nixpkgs.nixlore.dev>
References: <573532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573532/commits/1368b9deb1324b32d11f9c4331c413f9971bf23d
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/lasuite-meet.nix | 9 +++++++++
 pkgs/by-name/la/lasuite-meet/addon-outlook.nix   | 2 +-
 pkgs/by-name/la/lasuite-meet/frontend.nix        | 2 +-
 pkgs/by-name/la/lasuite-meet/mail.nix            | 2 +-
 pkgs/by-name/la/lasuite-meet/package.nix         | 6 +++---
 5 files changed, 15 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/web-apps/lasuite-meet.nix b/nixos/modules/services/web-apps/lasuite-meet.nix
index 9fff0e8a0b7a..ab2a8de153f5 100644
--- a/nixos/modules/services/web-apps/lasuite-meet.nix
+++ b/nixos/modules/services/web-apps/lasuite-meet.nix
@@ -434,6 +434,15 @@ in
       commonSystemdConfig
     ];
 
+    systemd.services.lasuite-meet-purge-inactive-rooms = lib.mkMerge [
+      {
+        description = "Scheduled job to purge inactive rooms from LaSuite Meet";
+        startAt = "daily";
+        serviceConfig.ExecStart = "${getExe cfg.package} purge_inactive_rooms";
+      }
+      commonSystemdConfig
+    ];
+
     services.postgresql = mkIf cfg.postgresql.createLocally {
       enable = true;
       ensureDatabases = [ "lasuite-meet" ];
diff --git a/pkgs/by-name/la/lasuite-meet/addon-outlook.nix b/pkgs/by-name/la/lasuite-meet/addon-outlook.nix
index 3995fb50ae7a..013699772a09 100644
--- a/pkgs/by-name/la/lasuite-meet/addon-outlook.nix
+++ b/pkgs/by-name/la/lasuite-meet/addon-outlook.nix
@@ -23,7 +23,7 @@ buildNpmPackage (finalAttrs: {
 
   npmDeps = fetchNpmDeps {
     inherit (finalAttrs) version src sourceRoot;
-    hash = "sha256-Roc12TRm+Qpm5fO9StlQoKCLZFSPmhRW8tFMfhP8+nA=";
+    hash = "sha256-PX+EfqPKg+n9ajKXS2eFX/XzNOMHatM3OQ265EW6NX0=";
   };
   npmBuildScript = "build";
 
diff --git a/pkgs/by-name/la/lasuite-meet/frontend.nix b/pkgs/by-name/la/lasuite-meet/frontend.nix
index 747bb0debb76..b393a6045c8b 100644
--- a/pkgs/by-name/la/lasuite-meet/frontend.nix
+++ b/pkgs/by-name/la/lasuite-meet/frontend.nix
@@ -17,7 +17,7 @@ buildNpmPackage (finalAttrs: {
       src
       sourceRoot
       ;
-    hash = "sha256-3IhXkNjb9ObPxcIwExHKeFGRhbWG9exsVZtzUNvGOxs=";
+    hash = "sha256-3O8QNXj3NG0vb7JmudnNzsqZmerMRyPsmz4b6TQBmtM=";
   };
   npmBuildScript = "build";
 
diff --git a/pkgs/by-name/la/lasuite-meet/mail.nix b/pkgs/by-name/la/lasuite-meet/mail.nix
index 14bf31505108..7ab785a355b5 100644
--- a/pkgs/by-name/la/lasuite-meet/mail.nix
+++ b/pkgs/by-name/la/lasuite-meet/mail.nix
@@ -22,7 +22,7 @@ buildNpmPackage (finalAttrs: {
     pname = "${finalAttrs.pname}-npm-deps";
     inherit version src;
     inherit (finalAttrs) sourceRoot;
-    hash = "sha256-9vZUKElS0cGkF/j0eh7WPZhhD9wRifw000nMve9W7IA=";
+    hash = "sha256-I4asJqWdm+HgkwB/dynBfmHStM+ElgHUoh/pq/vrfTI=";
   };
   npmBuildScript = "build";
 
diff --git a/pkgs/by-name/la/lasuite-meet/package.nix b/pkgs/by-name/la/lasuite-meet/package.nix
index 81ba7c3194b0..3f038a3d26d9 100644
--- a/pkgs/by-name/la/lasuite-meet/package.nix
+++ b/pkgs/by-name/la/lasuite-meet/package.nix
@@ -6,13 +6,13 @@
   python3,
 }:
 let
-  version = "1.31.0";
+  version = "1.35.0";
 
   src = fetchFromGitHub {
     owner = "suitenumerique";
     repo = "meet";
     tag = "v${version}";
-    hash = "sha256-yxOld2AfGjw282sx/e1G/iM2D8LUMwAeFyNUUvEmFjc=";
+    hash = "sha256-kH6A5tyrUuraJ+Ckn8U0k6UvSSE5kBULMWIPlOwiIs4=";
   };
 
   meta = {
@@ -46,7 +46,7 @@ python.pkgs.buildPythonApplication (finalAttrs: {
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "uv_build>=0.11.16,<0.12.0" "uv_build"
+      --replace-fail "uv_build>=0.12.6,<0.13.0" "uv_build"
   '';
 
   build-system = with python.pkgs; [ uv-build ];
