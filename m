From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/elk: fix settings need to be set at build time
Date: Mon, 05 Oct 2026 12:30:50 +0000
Message-ID: <570495.patch.45a52dafb23f@nixpkgs.nixlore.dev>
In-Reply-To: <570495@nixpkgs.nixlore.dev>
References: <570495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570495/commits/45a52dafb23fdf9ad23a45349e5f5ecec24c2cb9
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/elk.nix | 12 +++++++++++-
 nixos/tests/web-apps/elk.nix            | 16 +++++++++++++++-
 pkgs/by-name/el/elk/package.nix         | 14 +++++++++++---
 3 files changed, 37 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/web-apps/elk.nix b/nixos/modules/services/web-apps/elk.nix
index bb67a5786555..69c718884697 100644
--- a/nixos/modules/services/web-apps/elk.nix
+++ b/nixos/modules/services/web-apps/elk.nix
@@ -22,7 +22,17 @@ in
   options.services.elk = {
     enable = mkEnableOption "Elk, a nimble Mastodon web client";
 
-    package = mkPackageOption pkgs "elk" { };
+    package = mkPackageOption pkgs "elk" { } // {
+      apply =
+        pkg:
+        pkg.override {
+          extraBuildEnv = removeAttrs cfg.settings [
+            "HOST"
+            "PORT"
+            "NUXT_STORAGE_FS_BASE"
+          ];
+        };
+    };
 
     openFirewall = mkOption {
       type = types.bool;
diff --git a/nixos/tests/web-apps/elk.nix b/nixos/tests/web-apps/elk.nix
index 02c7d4f03575..439079ee8975 100644
--- a/nixos/tests/web-apps/elk.nix
+++ b/nixos/tests/web-apps/elk.nix
@@ -9,7 +9,11 @@
     {
       services.elk = {
         enable = true;
-        settings.NUXT_ADMIN_KEY = "test-key";
+        settings = {
+          NUXT_ADMIN_KEY = "test-key";
+          NUXT_PUBLIC_DEFAULT_SERVER = "mastodon.social";
+          NUXT_PUBLIC_SINGLE_INSTANCE = true;
+        };
       };
     };
 
@@ -45,6 +49,16 @@
         " | grep -F 'NUXT_ADMIN_KEY=test-key'"
     )
 
+    # Public defaults are baked into the client bundle, cf. https://github.com/elk-zone/elk/issues/2997
+    machine.succeed(
+        "curl --fail --silent http://localhost:3000/"
+        " | grep -F 'defaultServer:\"mastodon.social\"'"
+    )
+    machine.succeed(
+        "curl --fail --silent http://localhost:3000/"
+        " | grep -F 'singleInstance:true'"
+    )
+
     # The list of logged-in servers is read from the file system storage in
     # the state directory, which has to be picked up from the settings.
     machine.succeed(
diff --git a/pkgs/by-name/el/elk/package.nix b/pkgs/by-name/el/elk/package.nix
index a7e8ca6a94dc..0bb9bbd586eb 100644
--- a/pkgs/by-name/el/elk/package.nix
+++ b/pkgs/by-name/el/elk/package.nix
@@ -10,9 +10,11 @@
   pnpmBuildHook,
   makeWrapper,
   nixosTests,
+  extraBuildEnv ? { },
 }:
 let
   pnpm = pnpm_11;
+  toEnv = v: if lib.isBool v then lib.boolToString v else toString v;
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "elk";
@@ -53,10 +55,13 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       src
       ;
     fetcherVersion = 4;
-    hash = "sha256-+5hbR1nBInUKTalF7ZHMqPfi/etplR5aNsEE/a/ZASs=";
+    hash = "sha256-6K7EywYkJRgQmxGm6y1FTu/CRFlnf3+1LsvpzvAIxzk=";
   };
 
-  env.NUXT_TELEMETRY_DISABLED = "1";
+  env = {
+    NUXT_TELEMETRY_DISABLED = "1";
+  }
+  // lib.mapAttrs (_: v: toEnv v) extraBuildEnv;
 
   doCheck = true;
 
@@ -64,7 +69,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook preCheck
 
     # Runs the 'test:unit:ci' script, which does not need network access.
-    pnpm run test:unit:ci
+    # Snapshots assume default values, so custom build variables are unset.
+    env ${
+      lib.concatMapStringsSep " " (name: "-u ${name}") (builtins.attrNames extraBuildEnv)
+    } pnpm run test:unit:ci
 
     runHook postCheck
   '';
