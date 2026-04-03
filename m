From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ketesa: 0.11.4-etke54 -> 1.1.0
Date: Fri, 03 Apr 2026 11:03:55 +0000
Message-ID: <506270.patch.7ff7e9fd7976@nixpkgs.nixlore.dev>
In-Reply-To: <506270@nixpkgs.nixlore.dev>
References: <506270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506270/commits/7ff7e9fd797626a6d597fd1f5b88145330ffe676
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/etkecc/ketesa/releases/tag/v1.0.0
Changelog: https://github.com/etkecc/ketesa/releases/tag/v1.1.0
Diff: https://github.com/etkecc/ketesa/compare/v0.11.4-etke54...v1.1.0
---
 pkgs/by-name/ke/ketesa/package.nix            | 81 +++++++++++++++++++
 .../sy/synapse-admin-etkecc/package.nix       | 79 ------------------
 pkgs/top-level/aliases.nix                    |  1 +
 3 files changed, 82 insertions(+), 79 deletions(-)
 create mode 100644 pkgs/by-name/ke/ketesa/package.nix
 delete mode 100644 pkgs/by-name/sy/synapse-admin-etkecc/package.nix

diff --git a/pkgs/by-name/ke/ketesa/package.nix b/pkgs/by-name/ke/ketesa/package.nix
new file mode 100644
index 000000000000..247a7f21c244
--- /dev/null
+++ b/pkgs/by-name/ke/ketesa/package.nix
@@ -0,0 +1,81 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchYarnDeps,
+  yarnConfigHook,
+  yarnBuildHook,
+  nodejs,
+  nix-update-script,
+  writers,
+  baseUrl ? null,
+}:
+
+assert lib.asserts.assertMsg (
+  baseUrl == null
+) "The baseUrl parameter is deprecated, please use .withConfig instead";
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ketesa";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "etkecc";
+    repo = "ketesa";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-+MzoYREPLKEHT5fXAddYBVELDmmP7+aXQlm4s04kWy0=";
+  };
+
+  yarnOfflineCache = fetchYarnDeps {
+    yarnLock = finalAttrs.src + "/yarn.lock";
+    hash = "sha256-+q4Y0BNK1BggNyRw2gJ3swAe+ZK6A3N+oceBrx0a2uE=";
+  };
+
+  nativeBuildInputs = [
+    nodejs
+    yarnConfigHook
+    yarnBuildHook
+  ];
+
+  env = {
+    NODE_ENV = "production";
+    KETESA_VERSION = finalAttrs.version;
+  };
+
+  installPhase = ''
+    runHook preInstall
+    cp -r dist $out
+    runHook postInstall
+  '';
+
+  __darwinAllowLocalNetworking = true;
+
+  passthru = {
+    # https://github.com/etkecc/ketesa/blob/main/docs/config.md
+    withConfig =
+      config:
+      stdenv.mkDerivation {
+        inherit (finalAttrs) version meta;
+        pname = "ketesa-with-config";
+        dontUnpack = true;
+        configFile = writers.writeJSON "ketesa-config" config;
+        installPhase = ''
+          runHook preInstall
+          cp -r ${finalAttrs.finalPackage} $out
+          chmod -R +w $out
+          cp $configFile $out/config.json
+          runHook postInstall
+        '';
+      };
+
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Admin UI for Matrix servers, formerly Synapse Admin. Drop-in replacement with extended features, multi-backend support, and visual customization";
+    homepage = "https://github.com/etkecc/ketesa";
+    changelog = "https://github.com/etkecc/ketesa/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ defelo ];
+  };
+})
diff --git a/pkgs/by-name/sy/synapse-admin-etkecc/package.nix b/pkgs/by-name/sy/synapse-admin-etkecc/package.nix
deleted file mode 100644
index b46d2deb519f..000000000000
--- a/pkgs/by-name/sy/synapse-admin-etkecc/package.nix
+++ /dev/null
@@ -1,79 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchYarnDeps,
-  yarnConfigHook,
-  yarnBuildHook,
-  nodejs,
-  nix-update-script,
-  writers,
-  baseUrl ? null,
-}:
-
-assert lib.asserts.assertMsg (
-  baseUrl == null
-) "The baseUrl parameter is deprecated, please use .withConfig instead";
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "synapse-admin-etkecc";
-  version = "0.11.4-etke54";
-
-  src = fetchFromGitHub {
-    owner = "etkecc";
-    repo = "synapse-admin";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-/BH77wv9wWUIMcrDW5l8e+nQMHuJRtdKGqVfYl5XQzc=";
-  };
-
-  yarnOfflineCache = fetchYarnDeps {
-    yarnLock = finalAttrs.src + "/yarn.lock";
-    hash = "sha256-neKBMw0iDYLQG4GeoXlnU1SVwKADw0ATAHG1s1inH3U=";
-  };
-
-  nativeBuildInputs = [
-    nodejs
-    yarnConfigHook
-    yarnBuildHook
-  ];
-
-  env = {
-    NODE_ENV = "production";
-    SYNAPSE_ADMIN_VERSION = finalAttrs.version;
-  };
-
-  installPhase = ''
-    runHook preInstall
-    cp -r dist $out
-    runHook postInstall
-  '';
-
-  passthru = {
-    # https://github.com/etkecc/synapse-admin/blob/main/docs/config.md
-    withConfig =
-      config:
-      stdenv.mkDerivation {
-        inherit (finalAttrs) version meta;
-        pname = "synapse-admin-etkecc-with-config";
-        dontUnpack = true;
-        configFile = writers.writeJSON "synapse-admin-config" config;
-        installPhase = ''
-          runHook preInstall
-          cp -r ${finalAttrs.finalPackage} $out
-          chmod -R +w $out
-          cp $configFile $out/config.json
-          runHook postInstall
-        '';
-      };
-
-    updateScript = nix-update-script { };
-  };
-
-  meta = {
-    description = "Maintained fork of the admin console for (Matrix) Synapse homeservers, including additional features";
-    homepage = "https://github.com/etkecc/synapse-admin";
-    changelog = "https://github.com/etkecc/synapse-admin/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ defelo ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 76007cb15d3c..852a8c5b7598 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1916,6 +1916,7 @@ mapAliases {
   Sylk = throw "'Sylk' has been renamed to/replaced by 'sylk'"; # Converted to throw 2025-10-27
   symbiyosys = throw "'symbiyosys' has been renamed to/replaced by 'sby'"; # Converted to throw 2025-10-27
   syn2mas = throw "'syn2mas' has been removed. It has been integrated into the main matrix-authentication-service CLI as a subcommand: 'mas-cli syn2mas'."; # Added 2025-07-07
+  synapse-admin-etkecc = warnAlias "'synapse-admin-etkecc' has been renamed to 'ketesa'" ketesa; # Added 2026-04-03
   sync = throw "'sync' has been renamed to/replaced by 'taler-sync'"; # Converted to throw 2025-10-27
   syncall = throw "'syncall' has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-01
   syncthing-tray = throw "syncthing-tray has been removed because it is broken and unmaintained"; # Added 2025-05-18
