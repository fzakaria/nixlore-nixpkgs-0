From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] {python3Packages.,}kuzu: drop
Date: Sun, 15 Nov 2026 22:01:13 +0000
Message-ID: <588773.patch.040cfc3b230b@nixpkgs.nixlore.dev>
In-Reply-To: <588773@nixpkgs.nixlore.dev>
References: <588773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588773/commits/040cfc3b230bc83817434b92113d41cfbcd333dc
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. upstream repo is archived in 2025-10
  - https://github.com/kuzudb/kuzu
2. build on linux is broken since 2026-09 (probably gcc 16)
  - https://hydra.nixos.org/job/nixpkgs/unstable/python313Packages.kuzu.x86_64-linux
  - https://hydra.nixos.org/job/nixpkgs/unstable/python313Packages.kuzu.aarch64-linux
  - https://hydra.nixos.org/job/nixpkgs/unstable/kuzu.aarch64-linux
  - https://hydra.nixos.org/job/nixpkgs/unstable/kuzu.x86_64-linux

while darwin builds still work, since it's archived upstream it's not going to get any fixes
---
 pkgs/by-name/ku/kuzu/package.nix              | 48 -------------------
 .../python-modules/kuzu/default.nix           | 35 --------------
 .../python-modules/polars/default.nix         |  3 +-
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 6 files changed, 3 insertions(+), 87 deletions(-)
 delete mode 100644 pkgs/by-name/ku/kuzu/package.nix
 delete mode 100644 pkgs/development/python-modules/kuzu/default.nix

diff --git a/pkgs/by-name/ku/kuzu/package.nix b/pkgs/by-name/ku/kuzu/package.nix
deleted file mode 100644
index 151fe3dedee6..000000000000
--- a/pkgs/by-name/ku/kuzu/package.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  lib,
-  stdenv,
-  cmake,
-  ninja,
-  python3,
-  fetchFromGitHub,
-  versionCheckHook,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "kuzu";
-  version = "0.11.3";
-
-  src = fetchFromGitHub {
-    owner = "kuzudb";
-    repo = "kuzu";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-7TdSWKJ+tzDZ5ur5U762lz9hBAfldsbhcp21z46Rv6c=";
-  };
-
-  outputs = [
-    "out"
-    "lib"
-    "dev"
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    ninja
-    python3
-  ];
-
-  nativeInstallCheckInputs = [
-    versionCheckHook
-  ];
-  doInstallCheck = true;
-
-  meta = {
-    changelog = "https://github.com/kuzudb/kuzu/releases/tag/v${finalAttrs.version}";
-    description = "Embeddable property graph database management system";
-    homepage = "https://github.com/kuzudb/kuzu";
-    license = lib.licenses.mit;
-    mainProgram = "kuzu";
-    maintainers = with lib.maintainers; [ sdht0 ];
-    platforms = lib.platforms.all;
-  };
-})
diff --git a/pkgs/development/python-modules/kuzu/default.nix b/pkgs/development/python-modules/kuzu/default.nix
deleted file mode 100644
index 4f787daea054..000000000000
--- a/pkgs/development/python-modules/kuzu/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  setuptools-scm,
-  cmake,
-}:
-
-buildPythonPackage rec {
-  pname = "kuzu";
-  version = "0.11.3";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-576jyjDEu0Ynku7cqn8hJcgAskO7SocuHu3BaRfBlno=";
-  };
-
-  pyproject = true;
-
-  nativeBuildInputs = [
-    setuptools-scm
-    cmake
-  ];
-
-  dontUseCmakeConfigure = true;
-
-  pythonImportsCheck = [ "kuzu" ];
-
-  meta = {
-    description = "Python bindings for Kuzu, an embeddable property graph database management system";
-    homepage = "https://github.com/kuzudb/kuzu";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ sdht0 ];
-  };
-}
diff --git a/pkgs/development/python-modules/polars/default.nix b/pkgs/development/python-modules/polars/default.nix
index 2a66d91af752..950e7861b283 100644
--- a/pkgs/development/python-modules/polars/default.nix
+++ b/pkgs/development/python-modules/polars/default.nix
@@ -196,7 +196,6 @@ buildPythonPackage (finalAttrs: {
         ps.hypothesis
         ps.jax
         ps.jaxlib
-        (ps.kuzu or null)
         ps.matplotlib
         ps.moto
         ps.nest-asyncio
@@ -228,7 +227,7 @@ buildPythonPackage (finalAttrs: {
       "--dist=loadgroup"
     ];
     disabledTests = [
-      "test_read_kuzu_graph_database" # kuzu
+      "test_read_kuzu_graph_database" # kuzu was dropped from nixpkgs
       "test_read_database_cx_credentials" # connectorx
 
       # adbc_driver_.*
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index faa859b9c65b..86366cfb2b6a 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1401,6 +1401,7 @@ mapAliases {
   kubei = throw "'kubei' has been renamed to/replaced by 'kubeclarity'"; # Converted to throw 2025-10-27
   kubo-migrator-all-fs-repo-migrations = throw "'kubo-migrator-all-fs-repo-migrations' has been renamed to/replaced by 'kubo-fs-repo-migrations'"; # Converted to throw 2025-10-27
   kup = throw "'kup' has been removed due to outdated KF5 dependencies. A Qt6 version is available at 'kdePackages.kup'."; # Added 2026-05-01
+  kuzu = throw "'kuzu' was removed from nixpkgs because it was broken and the upstream repo is archived"; # Added 2026-11-15
   kwalletcli = throw "'kwalletcli' has been removed, as Plasma 5 has reached end of life. A Qt6 version is available at 'kdePackages.kwallet' with the application 'kwallet-query'."; # Added 2026-05-14
   kwm = throw "'kwm' has been removed since upstream is a 404"; # Added 2025-12-21
   ladspaH = warnAlias "'ladspaH' has been renamed to 'ladspa-header'" ladspa-header; # Added 2026-02-08
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 8e8b8b273e24..29584286f3f1 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -386,6 +386,7 @@ mapAliases {
   keyrings-passwordstore = throw "keyrings-passwordstore has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-03
   kivy-garden-modernmenu = throw "kivy-garden-modernmenu has been removed as it's abandoned since 2019"; # added 2025-05-25
   konnected = throw "konnected has been removed, because the home-assistant integration that required it has been deprecated and removed. See https://support.konnected.io/migrating-from-konnected-legacy-home-assistant-integration-to-esphome."; # Added 2026-06-04
+  kuzu = throw "'kuzu' was removed from nixpkgs because it was broken and the upstream repo is archived"; # Added 2026-11-15
   langchain-experimental = throw "'langchain-experimental' has been removed because the upstream repository was archived in 2026-05-26"; # Added 2026-05-27
   langchain-standard-tests = throw "'langchain-standard-tests' has been renamed to/replaced by 'langchain-tests'"; # Converted to throw 2025-10-29
   langchainplus-sdk = throw "'langchainplus-sdk' has been renamed to/replaced by 'langsmith'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cf76aa3e0f89..5f7472f28205 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9413,8 +9413,6 @@ self: super: with self; {
 
   kurbopy = callPackage ../development/python-modules/kurbopy { };
 
-  kuzu = callPackage ../development/python-modules/kuzu { };
-
   kvf = callPackage ../development/python-modules/kvf { };
 
   l18n = callPackage ../development/python-modules/l18n { };
