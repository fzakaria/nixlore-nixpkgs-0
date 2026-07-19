From: "Andrew Zah" <zah@andrewzah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nushell: mv plugins to by-name/nu/nushell/plugins
Date: Sun, 19 Jul 2026 07:55:37 +0000
Message-ID: <543446.patch.81122854f223@nixpkgs.nixlore.dev>
In-Reply-To: <543446@nixpkgs.nixlore.dev>
References: <543446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543446/commits/81122854f223b0917b0a2a5db5ff336408d4b843
X-GitHub-Login: andrewzah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nu/nushell-plugin-bson/package.nix        | 37 -----------------
 .../nu/nushell-plugin-dbus/package.nix        | 40 -------------------
 .../package.nix                               | 31 --------------
 .../nu/nushell-plugin-formats/package.nix     | 32 ---------------
 .../nu/nushell-plugin-gstat/package.nix       | 34 ----------------
 .../by-name/nu/nushell-plugin-hcl/package.nix | 37 -----------------
 .../nu/nushell-plugin-highlight/package.nix   | 38 ------------------
 .../by-name/nu/nushell-plugin-net/package.nix | 39 ------------------
 .../nu/nushell-plugin-polars/package.nix      | 36 -----------------
 .../nu/nushell-plugin-query/package.nix       | 38 ------------------
 .../nu/nushell-plugin-semver/package.nix      | 31 --------------
 .../nu/nushell-plugin-skim/package.nix        | 33 ---------------
 .../nu/nushell-plugin-units/package.nix       | 35 ----------------
 .../nu/nushell/plugins/bson/package.nix       | 37 +++++++++++++++++
 .../nu/nushell/plugins/dbus/package.nix       | 40 +++++++++++++++++++
 pkgs/by-name/nu/nushell/plugins/default.nix   | 19 +++++++++
 .../plugins/desktop_notifications/package.nix | 31 ++++++++++++++
 .../nu/nushell/plugins/formats/package.nix    | 32 +++++++++++++++
 .../nu/nushell/plugins/gstat/package.nix      | 34 ++++++++++++++++
 .../nu/nushell/plugins/hcl/package.nix        | 37 +++++++++++++++++
 .../nu/nushell/plugins/highlight/package.nix  | 38 ++++++++++++++++++
 .../nu/nushell/plugins/net/package.nix        | 39 ++++++++++++++++++
 .../nu/nushell/plugins/polars/package.nix     | 36 +++++++++++++++++
 .../nu/nushell/plugins/query/package.nix      | 38 ++++++++++++++++++
 .../nu/nushell/plugins/semver/package.nix     | 31 ++++++++++++++
 .../nu/nushell/plugins/skim/package.nix       | 33 +++++++++++++++
 .../nu/nushell/plugins/units/package.nix      | 35 ++++++++++++++++
 pkgs/top-level/all-packages.nix               | 20 +---------
 28 files changed, 481 insertions(+), 480 deletions(-)
 delete mode 100644 pkgs/by-name/nu/nushell-plugin-bson/package.nix
 delete mode 100644 pkgs/by-name/nu/nushell-plugin-dbus/package.nix
 delete mode 100644 pkgs/by-name/nu/nushell-plugin-desktop_notifications/package.nix
 delete mode 100644 pkgs/by-name/nu/nushell-plugin-formats/package.nix
 delete mode 100644 pkgs/by-name/nu/nushell-plugin-gstat/package.nix
 delete mode 100644 pkgs/by-name/nu/nushell-plugin-hcl/package.nix
 delete mode 100644 pkgs/by-name/nu/nushell-plugin-highlight/package.nix
 delete mode 100644 pkgs/by-name/nu/nushell-plugin-net/package.nix
 delete mode 100644 pkgs/by-name/nu/nushell-plugin-polars/package.nix
 delete mode 100644 pkgs/by-name/nu/nushell-plugin-query/package.nix
 delete mode 100644 pkgs/by-name/nu/nushell-plugin-semver/package.nix
 delete mode 100644 pkgs/by-name/nu/nushell-plugin-skim/package.nix
 delete mode 100644 pkgs/by-name/nu/nushell-plugin-units/package.nix
 create mode 100644 pkgs/by-name/nu/nushell/plugins/bson/package.nix
 create mode 100644 pkgs/by-name/nu/nushell/plugins/dbus/package.nix
 create mode 100644 pkgs/by-name/nu/nushell/plugins/default.nix
 create mode 100644 pkgs/by-name/nu/nushell/plugins/desktop_notifications/package.nix
 create mode 100644 pkgs/by-name/nu/nushell/plugins/formats/package.nix
 create mode 100644 pkgs/by-name/nu/nushell/plugins/gstat/package.nix
 create mode 100644 pkgs/by-name/nu/nushell/plugins/hcl/package.nix
 create mode 100644 pkgs/by-name/nu/nushell/plugins/highlight/package.nix
 create mode 100644 pkgs/by-name/nu/nushell/plugins/net/package.nix
 create mode 100644 pkgs/by-name/nu/nushell/plugins/polars/package.nix
 create mode 100644 pkgs/by-name/nu/nushell/plugins/query/package.nix
 create mode 100644 pkgs/by-name/nu/nushell/plugins/semver/package.nix
 create mode 100644 pkgs/by-name/nu/nushell/plugins/skim/package.nix
 create mode 100644 pkgs/by-name/nu/nushell/plugins/units/package.nix

diff --git a/pkgs/by-name/nu/nushell-plugin-bson/package.nix b/pkgs/by-name/nu/nushell-plugin-bson/package.nix
deleted file mode 100644
index 2b2b89d144e1..000000000000
--- a/pkgs/by-name/nu/nushell-plugin-bson/package.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchFromGitHub,
-  nix-update-script,
-  llvmPackages,
-}:
-
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "nu_plugin_bson";
-  version = "26.1130.0";
-
-  src = fetchFromGitHub {
-    owner = "Kissaki";
-    repo = "nu_plugin_bson";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-H+pgAckWFW/jPnIL6i90BBothX5zT3/hbcDhmdvdZmY=";
-  };
-
-  cargoHash = "sha256-aGUlItPfrr3Uz/t1XEXBtGM285up3A5Wva1QMKwBrg0=";
-
-  nativeBuildInputs = [
-    llvmPackages.libclang
-  ];
-
-  env.LIBCLANG_PATH = "${llvmPackages.libclang.lib}/lib";
-
-  passthru.update-script = nix-update-script { };
-  meta = {
-    description = " Nushell plugin for BSON (Binary JSON) format `from bson` and `to bson`";
-    homepage = "https://github.com/Kissaki/nu_plugin_bson";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ philocalyst ];
-    mainProgram = "nu_plugin_bson";
-    platforms = lib.platforms.unix ++ lib.platforms.windows;
-  };
-})
diff --git a/pkgs/by-name/nu/nushell-plugin-dbus/package.nix b/pkgs/by-name/nu/nushell-plugin-dbus/package.nix
deleted file mode 100644
index d989b61def66..000000000000
--- a/pkgs/by-name/nu/nushell-plugin-dbus/package.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  stdenv,
-  lib,
-  rustPlatform,
-  pkg-config,
-  nix-update-script,
-  fetchFromGitHub,
-  dbus,
-}:
-
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "nu_plugin_dbus";
-  version = "0.14.0";
-
-  src = fetchFromGitHub {
-    owner = "devyn";
-    repo = "nu_plugin_dbus";
-    tag = finalAttrs.version;
-    hash = "sha256-Ga+1zFwS/v+3iKVEz7TFmJjyBW/gq6leHeyH2vjawto=";
-  };
-
-  cargoHash = "sha256-7pD5LA1ytO7VqFnHwgf7vW9eS3olnZBgdsj+rmcHkbU=";
-
-  nativeBuildInputs = [ pkg-config ] ++ lib.optionals stdenv.cc.isClang [ rustPlatform.bindgenHook ];
-  buildInputs = [ dbus ];
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Nushell plugin for communicating with D-Bus";
-    mainProgram = "nu_plugin_dbus";
-    homepage = "https://github.com/devyn/nu_plugin_dbus";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ aftix ];
-    platforms = lib.platforms.linux;
-    # "Plugin `dbus` is compiled for nushell version 0.101.0, which is not
-    # compatible with version 0.105.1"
-    broken = true;
-  };
-})
diff --git a/pkgs/by-name/nu/nushell-plugin-desktop_notifications/package.nix b/pkgs/by-name/nu/nushell-plugin-desktop_notifications/package.nix
deleted file mode 100644
index 76cc59030954..000000000000
--- a/pkgs/by-name/nu/nushell-plugin-desktop_notifications/package.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchFromGitHub,
-  nix-update-script,
-}:
-
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "nu_plugin_desktop_notifications";
-  version = "0.114.1";
-
-  src = fetchFromGitHub {
-    owner = "FMotalleb";
-    repo = "nu_plugin_desktop_notifications";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-/41DHPv9UKHUY551UppiauEiwoB0qQnkSrl6pHytwLs=";
-  };
-
-  cargoHash = "sha256-csBlo1Gly1LbvMxfmydmLlzhQh7ul2haLr7IAq/GlbI=";
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Nushell plugin for sending desktop notifications";
-    mainProgram = "nu_plugin_desktop_notifications";
-    homepage = "https://github.com/FMotalleb/nu_plugin_desktop_notifications";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ timon ];
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
-  };
-})
diff --git a/pkgs/by-name/nu/nushell-plugin-formats/package.nix b/pkgs/by-name/nu/nushell-plugin-formats/package.nix
deleted file mode 100644
index d008f8e9bb59..000000000000
--- a/pkgs/by-name/nu/nushell-plugin-formats/package.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-  stdenv,
-  lib,
-  rustPlatform,
-  nushell,
-  pkg-config,
-  nix-update-script,
-}:
-
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "nu_plugin_formats";
-  inherit (nushell) version src cargoHash;
-
-  nativeBuildInputs = [ pkg-config ] ++ lib.optionals stdenv.cc.isClang [ rustPlatform.bindgenHook ];
-
-  buildAndTestSubdir = "crates/nu_plugin_formats";
-
-  passthru.updateScript = nix-update-script {
-    # Skip the version check and only check the hash because we inherit version from nushell.
-    extraArgs = [ "--version=skip" ];
-  };
-
-  meta = {
-    description = "Formats plugin for Nushell";
-    mainProgram = "nu_plugin_formats";
-    homepage = "https://github.com/nushell/nushell/tree/${finalAttrs.version}/crates/nu_plugin_formats";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      viraptor
-    ];
-  };
-})
diff --git a/pkgs/by-name/nu/nushell-plugin-gstat/package.nix b/pkgs/by-name/nu/nushell-plugin-gstat/package.nix
deleted file mode 100644
index 761c6d1c1fb2..000000000000
--- a/pkgs/by-name/nu/nushell-plugin-gstat/package.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  stdenv,
-  lib,
-  rustPlatform,
-  openssl,
-  nushell,
-  pkg-config,
-  nix-update-script,
-}:
-
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "nu_plugin_gstat";
-  inherit (nushell) version src cargoHash;
-
-  nativeBuildInputs = [ pkg-config ] ++ lib.optionals stdenv.cc.isClang [ rustPlatform.bindgenHook ];
-  buildInputs = [ openssl ];
-
-  buildAndTestSubdir = "crates/nu_plugin_gstat";
-
-  passthru.updateScript = nix-update-script {
-    # Skip the version check and only check the hash because we inherit version from nushell.
-    extraArgs = [ "--version=skip" ];
-  };
-
-  meta = {
-    description = "Git status plugin for Nushell";
-    mainProgram = "nu_plugin_gstat";
-    homepage = "https://github.com/nushell/nushell/tree/${finalAttrs.version}/crates/nu_plugin_gstat";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      mrkkrp
-    ];
-  };
-})
diff --git a/pkgs/by-name/nu/nushell-plugin-hcl/package.nix b/pkgs/by-name/nu/nushell-plugin-hcl/package.nix
deleted file mode 100644
index 1c234689cb2b..000000000000
--- a/pkgs/by-name/nu/nushell-plugin-hcl/package.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  stdenv,
-  lib,
-  rustPlatform,
-  pkg-config,
-  nix-update-script,
-  fetchFromGitHub,
-}:
-
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "nu_plugin_hcl";
-  version = "0.114.1";
-
-  src = fetchFromGitHub {
-    owner = "Yethal";
-    repo = "nu_plugin_hcl";
-    tag = finalAttrs.version;
-    hash = "sha256-qhrKEArTI7DeSBJqdzSkZiQmkDtnPAn4KkZ7djH3wmY=";
-  };
-
-  cargoHash = "sha256-+Vayvr53jxs2bRGa/8TWmRdcOEzIYsrY8dg1Z0Dgbm0=";
-
-  nativeBuildInputs = [ pkg-config ] ++ lib.optionals stdenv.cc.isClang [ rustPlatform.bindgenHook ];
-
-  # there are no tests
-  doCheck = false;
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Nushell plugin for parsing Hashicorp Configuration Language files";
-    mainProgram = "nu_plugin_hcl";
-    homepage = "https://github.com/Yethal/nu_plugin_hcl";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ yethal ];
-  };
-})
diff --git a/pkgs/by-name/nu/nushell-plugin-highlight/package.nix b/pkgs/by-name/nu/nushell-plugin-highlight/package.nix
deleted file mode 100644
index 3b6ac7f9588c..000000000000
--- a/pkgs/by-name/nu/nushell-plugin-highlight/package.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{
-  stdenv,
-  lib,
-  rustPlatform,
-  pkg-config,
-  nix-update-script,
-  fetchFromGitHub,
-}:
-
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "nu_plugin_highlight";
-  version = "1.4.15+0.113.1";
-
-  src = fetchFromGitHub {
-    owner = "cptpiepmatz";
-    repo = "nu-plugin-highlight";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-zJYbtGpQU0CrAu7sEQWv06hJj/PCD/iYCLOLrNmsL5U=";
-    fetchSubmodules = true;
-  };
-
-  cargoHash = "sha256-oJtmmKRylOZQjBBifvWBx7ikwK2inGg8rGb/rPZ/t/s=";
-
-  nativeBuildInputs = [ pkg-config ] ++ lib.optionals stdenv.cc.isClang [ rustPlatform.bindgenHook ];
-
-  # there are no tests
-  doCheck = false;
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "`nushell` plugin for syntax highlighting";
-    mainProgram = "nu_plugin_highlight";
-    homepage = "https://github.com/cptpiepmatz/nu-plugin-highlight";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ mgttlinger ];
-  };
-})
diff --git a/pkgs/by-name/nu/nushell-plugin-net/package.nix b/pkgs/by-name/nu/nushell-plugin-net/package.nix
deleted file mode 100644
index 6e8314d80937..000000000000
--- a/pkgs/by-name/nu/nushell-plugin-net/package.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  stdenv,
-  lib,
-  rustPlatform,
-  fetchFromGitHub,
-  nix-update-script,
-}:
-
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "nu_plugin_net";
-  version = "1.10.0";
-
-  src = fetchFromGitHub {
-    owner = "fennewald";
-    repo = "nu_plugin_net";
-    tag = finalAttrs.version;
-    hash = "sha256-HiNydU40FprxVmRRZtnXom2kFYI04mbeuGTq8+BMh7o=";
-  };
-
-  cargoHash = "sha256-tq0XqY2B7tC2ep8vH6T3nkAqxqhniqzYnhbkfB3SbHU=";
-
-  nativeBuildInputs = lib.optionals stdenv.cc.isClang [ rustPlatform.bindgenHook ];
-
-  # there are no tests
-  doCheck = false;
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Nushell plugin to list system network interfaces";
-    homepage = "https://github.com/fennewald/nu_plugin_net";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ happysalada ];
-    mainProgram = "nu_plugin_net";
-    # "Plugin `net` is compiled for nushell version 0.104.0, which is not
-    # compatible with version 0.105.1"
-    broken = true;
-  };
-})
diff --git a/pkgs/by-name/nu/nushell-plugin-polars/package.nix b/pkgs/by-name/nu/nushell-plugin-polars/package.nix
deleted file mode 100644
index bfd1aeba1821..000000000000
--- a/pkgs/by-name/nu/nushell-plugin-polars/package.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  stdenv,
-  lib,
-  rustPlatform,
-  openssl,
-  nushell,
-  pkg-config,
-  nix-update-script,
-}:
-
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "nu_plugin_polars";
-  inherit (nushell) version src cargoHash;
-
-  nativeBuildInputs = [ pkg-config ] ++ lib.optionals stdenv.cc.isClang [ rustPlatform.bindgenHook ];
-  buildInputs = [ openssl ];
-
-  buildAndTestSubdir = "crates/nu_plugin_polars";
-
-  checkFlags = [
-    "--skip=dataframe::command::core::to_repr::test::test_examples"
-  ];
-
-  passthru.updateScript = nix-update-script {
-    # Skip the version check and only check the hash because we inherit version from nushell.
-    extraArgs = [ "--version=skip" ];
-  };
-
-  meta = {
-    description = "Nushell dataframe plugin commands based on polars";
-    mainProgram = "nu_plugin_polars";
-    homepage = "https://github.com/nushell/nushell/tree/${finalAttrs.version}/crates/nu_plugin_polars";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ joaquintrinanes ];
-  };
-})
diff --git a/pkgs/by-name/nu/nushell-plugin-query/package.nix b/pkgs/by-name/nu/nushell-plugin-query/package.nix
deleted file mode 100644
index d9362abb8583..000000000000
--- a/pkgs/by-name/nu/nushell-plugin-query/package.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{
-  stdenv,
-  lib,
-  rustPlatform,
-  nushell,
-  nix-update-script,
-  pkg-config,
-  openssl,
-  curl,
-}:
-
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "nu_plugin_query";
-  inherit (nushell) version src cargoHash;
-
-  nativeBuildInputs = [ pkg-config ] ++ lib.optionals stdenv.cc.isClang [ rustPlatform.bindgenHook ];
-  buildInputs = [
-    openssl
-    curl
-  ];
-
-  buildAndTestSubdir = "crates/nu_plugin_query";
-
-  passthru.updateScript = nix-update-script {
-    # Skip the version check and only check the hash because we inherit version from nushell.
-    extraArgs = [ "--version=skip" ];
-  };
-
-  meta = {
-    description = "Nushell plugin to query JSON, XML, and various web data";
-    mainProgram = "nu_plugin_query";
-    homepage = "https://github.com/nushell/nushell/tree/${finalAttrs.version}/crates/nu_plugin_query";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      happysalada
-    ];
-  };
-})
diff --git a/pkgs/by-name/nu/nushell-plugin-semver/package.nix b/pkgs/by-name/nu/nushell-plugin-semver/package.nix
deleted file mode 100644
index dbddc5a9d324..000000000000
--- a/pkgs/by-name/nu/nushell-plugin-semver/package.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchFromGitHub,
-  nix-update-script,
-}:
-
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "nu_plugin_semver";
-  version = "0.11.17";
-
-  src = fetchFromGitHub {
-    owner = "abusch";
-    repo = "nu_plugin_semver";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-GJ3B7dENuSEZSkHV42plt7tsGLZPqqXCO3c/0ILZQ1Y=";
-  };
-
-  cargoHash = "sha256-U3wwXtvnHfbxfH5awVJbSI4OaVd/c/TsQHzaUljw99o=";
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Nushell plugin to work with semver versions";
-    homepage = "https://github.com/abusch/nu_plugin_semver";
-    changelog = "https://github.com/abusch/nu_plugin_semver/blob/${finalAttrs.src.tag}/CHANGELOG.md";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ koffydrop ];
-    mainProgram = "nu_plugin_semver";
-  };
-})
diff --git a/pkgs/by-name/nu/nushell-plugin-skim/package.nix b/pkgs/by-name/nu/nushell-plugin-skim/package.nix
deleted file mode 100644
index ac2910848e8d..000000000000
--- a/pkgs/by-name/nu/nushell-plugin-skim/package.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  stdenv,
-  lib,
-  rustPlatform,
-  nix-update-script,
-  fetchFromGitHub,
-}:
-
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "nu_plugin_skim";
-  version = "0.29.1";
-
-  src = fetchFromGitHub {
-    owner = "idanarye";
-    repo = "nu_plugin_skim";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-Ddnn5H2NjYuv+7v4JxT56pq5Kr7N8yv+NG5gYITf4qc=";
-  };
-
-  cargoHash = "sha256-ZYG8nIh/nQ3nRGkN3pnU6j7BMR5fOx/qOYppdZdfXe0=";
-
-  nativeBuildInputs = lib.optionals stdenv.cc.isClang [ rustPlatform.bindgenHook ];
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Nushell plugin that adds integrates the skim fuzzy finder";
-    mainProgram = "nu_plugin_skim";
-    homepage = "https://github.com/idanarye/nu_plugin_skim";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ aftix ];
-  };
-})
diff --git a/pkgs/by-name/nu/nushell-plugin-units/package.nix b/pkgs/by-name/nu/nushell-plugin-units/package.nix
deleted file mode 100644
index 021ebe374490..000000000000
--- a/pkgs/by-name/nu/nushell-plugin-units/package.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  stdenv,
-  lib,
-  rustPlatform,
-  pkg-config,
-  nix-update-script,
-  fetchFromGitHub,
-}:
-
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "nu_plugin_units";
-  version = "0.1.7";
-
-  src = fetchFromGitHub {
-    owner = "JosephTLyons";
-    repo = "nu_plugin_units";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-4donh0UlBbaEwgDxUECKTPWGLuAc9KUmrRty2Ob7ZMA=";
-  };
-
-  cargoHash = "sha256-MjalDrjJTAHay9zcPhA8br2tOkkIzE4etL+yF5MKetY=";
-
-  nativeBuildInputs = [ pkg-config ] ++ lib.optionals stdenv.cc.isClang [ rustPlatform.bindgenHook ];
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Nushell plugin for easily converting between common units";
-    mainProgram = "nu_plugin_units";
-    homepage = "https://github.com/JosephTLyons/nu_plugin_units";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ mgttlinger ];
-    broken = true;
-  };
-})
diff --git a/pkgs/by-name/nu/nushell/plugins/bson/package.nix b/pkgs/by-name/nu/nushell/plugins/bson/package.nix
new file mode 100644
index 000000000000..2b2b89d144e1
--- /dev/null
+++ b/pkgs/by-name/nu/nushell/plugins/bson/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+  llvmPackages,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "nu_plugin_bson";
+  version = "26.1130.0";
+
+  src = fetchFromGitHub {
+    owner = "Kissaki";
+    repo = "nu_plugin_bson";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-H+pgAckWFW/jPnIL6i90BBothX5zT3/hbcDhmdvdZmY=";
+  };
+
+  cargoHash = "sha256-aGUlItPfrr3Uz/t1XEXBtGM285up3A5Wva1QMKwBrg0=";
+
+  nativeBuildInputs = [
+    llvmPackages.libclang
+  ];
+
+  env.LIBCLANG_PATH = "${llvmPackages.libclang.lib}/lib";
+
+  passthru.update-script = nix-update-script { };
+  meta = {
+    description = " Nushell plugin for BSON (Binary JSON) format `from bson` and `to bson`";
+    homepage = "https://github.com/Kissaki/nu_plugin_bson";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ philocalyst ];
+    mainProgram = "nu_plugin_bson";
+    platforms = lib.platforms.unix ++ lib.platforms.windows;
+  };
+})
diff --git a/pkgs/by-name/nu/nushell/plugins/dbus/package.nix b/pkgs/by-name/nu/nushell/plugins/dbus/package.nix
new file mode 100644
index 000000000000..d989b61def66
--- /dev/null
+++ b/pkgs/by-name/nu/nushell/plugins/dbus/package.nix
@@ -0,0 +1,40 @@
+{
+  stdenv,
+  lib,
+  rustPlatform,
+  pkg-config,
+  nix-update-script,
+  fetchFromGitHub,
+  dbus,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "nu_plugin_dbus";
+  version = "0.14.0";
+
+  src = fetchFromGitHub {
+    owner = "devyn";
+    repo = "nu_plugin_dbus";
+    tag = finalAttrs.version;
+    hash = "sha256-Ga+1zFwS/v+3iKVEz7TFmJjyBW/gq6leHeyH2vjawto=";
+  };
+
+  cargoHash = "sha256-7pD5LA1ytO7VqFnHwgf7vW9eS3olnZBgdsj+rmcHkbU=";
+
+  nativeBuildInputs = [ pkg-config ] ++ lib.optionals stdenv.cc.isClang [ rustPlatform.bindgenHook ];
+  buildInputs = [ dbus ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Nushell plugin for communicating with D-Bus";
+    mainProgram = "nu_plugin_dbus";
+    homepage = "https://github.com/devyn/nu_plugin_dbus";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ aftix ];
+    platforms = lib.platforms.linux;
+    # "Plugin `dbus` is compiled for nushell version 0.101.0, which is not
+    # compatible with version 0.105.1"
+    broken = true;
+  };
+})
diff --git a/pkgs/by-name/nu/nushell/plugins/default.nix b/pkgs/by-name/nu/nushell/plugins/default.nix
new file mode 100644
index 000000000000..257486986b51
--- /dev/null
+++ b/pkgs/by-name/nu/nushell/plugins/default.nix
@@ -0,0 +1,19 @@
+{
+  callPackage,
+  dbus,
+}:
+{
+  bson = callPackage ./bson/package.nix;
+  dbus = callPackage ./dbus/package.nix { inherit dbus; };
+  desktop_notifications = callPackage ./desktop_notifications/package.nix { };
+  formats = callPackage ./formats/package.nix { };
+  gstat = callPackage ./gstat/package.nix { };
+  hcl = callPackage ./hcl/package.nix { };
+  highlight = callPackage ./highlight/package.nix { };
+  net = callPackage ./net/package.nix { };
+  polars = callPackage ./polars/package.nix { };
+  query = callPackage ./query/package.nix { };
+  semver = callPackage ./semver/package.nix { };
+  skim = callPackage ./skim/package.nix { };
+  units = callPackage ./units/package.nix { };
+}
diff --git a/pkgs/by-name/nu/nushell/plugins/desktop_notifications/package.nix b/pkgs/by-name/nu/nushell/plugins/desktop_notifications/package.nix
new file mode 100644
index 000000000000..76cc59030954
--- /dev/null
+++ b/pkgs/by-name/nu/nushell/plugins/desktop_notifications/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "nu_plugin_desktop_notifications";
+  version = "0.114.1";
+
+  src = fetchFromGitHub {
+    owner = "FMotalleb";
+    repo = "nu_plugin_desktop_notifications";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-/41DHPv9UKHUY551UppiauEiwoB0qQnkSrl6pHytwLs=";
+  };
+
+  cargoHash = "sha256-csBlo1Gly1LbvMxfmydmLlzhQh7ul2haLr7IAq/GlbI=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Nushell plugin for sending desktop notifications";
+    mainProgram = "nu_plugin_desktop_notifications";
+    homepage = "https://github.com/FMotalleb/nu_plugin_desktop_notifications";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ timon ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
diff --git a/pkgs/by-name/nu/nushell/plugins/formats/package.nix b/pkgs/by-name/nu/nushell/plugins/formats/package.nix
new file mode 100644
index 000000000000..d008f8e9bb59
--- /dev/null
+++ b/pkgs/by-name/nu/nushell/plugins/formats/package.nix
@@ -0,0 +1,32 @@
+{
+  stdenv,
+  lib,
+  rustPlatform,
+  nushell,
+  pkg-config,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "nu_plugin_formats";
+  inherit (nushell) version src cargoHash;
+
+  nativeBuildInputs = [ pkg-config ] ++ lib.optionals stdenv.cc.isClang [ rustPlatform.bindgenHook ];
+
+  buildAndTestSubdir = "crates/nu_plugin_formats";
+
+  passthru.updateScript = nix-update-script {
+    # Skip the version check and only check the hash because we inherit version from nushell.
+    extraArgs = [ "--version=skip" ];
+  };
+
+  meta = {
+    description = "Formats plugin for Nushell";
+    mainProgram = "nu_plugin_formats";
+    homepage = "https://github.com/nushell/nushell/tree/${finalAttrs.version}/crates/nu_plugin_formats";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      viraptor
+    ];
+  };
+})
diff --git a/pkgs/by-name/nu/nushell/plugins/gstat/package.nix b/pkgs/by-name/nu/nushell/plugins/gstat/package.nix
new file mode 100644
index 000000000000..761c6d1c1fb2
--- /dev/null
+++ b/pkgs/by-name/nu/nushell/plugins/gstat/package.nix
@@ -0,0 +1,34 @@
+{
+  stdenv,
+  lib,
+  rustPlatform,
+  openssl,
+  nushell,
+  pkg-config,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "nu_plugin_gstat";
+  inherit (nushell) version src cargoHash;
+
+  nativeBuildInputs = [ pkg-config ] ++ lib.optionals stdenv.cc.isClang [ rustPlatform.bindgenHook ];
+  buildInputs = [ openssl ];
+
+  buildAndTestSubdir = "crates/nu_plugin_gstat";
+
+  passthru.updateScript = nix-update-script {
+    # Skip the version check and only check the hash because we inherit version from nushell.
+    extraArgs = [ "--version=skip" ];
+  };
+
+  meta = {
+    description = "Git status plugin for Nushell";
+    mainProgram = "nu_plugin_gstat";
+    homepage = "https://github.com/nushell/nushell/tree/${finalAttrs.version}/crates/nu_plugin_gstat";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      mrkkrp
+    ];
+  };
+})
diff --git a/pkgs/by-name/nu/nushell/plugins/hcl/package.nix b/pkgs/by-name/nu/nushell/plugins/hcl/package.nix
new file mode 100644
index 000000000000..1c234689cb2b
--- /dev/null
+++ b/pkgs/by-name/nu/nushell/plugins/hcl/package.nix
@@ -0,0 +1,37 @@
+{
+  stdenv,
+  lib,
+  rustPlatform,
+  pkg-config,
+  nix-update-script,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "nu_plugin_hcl";
+  version = "0.114.1";
+
+  src = fetchFromGitHub {
+    owner = "Yethal";
+    repo = "nu_plugin_hcl";
+    tag = finalAttrs.version;
+    hash = "sha256-qhrKEArTI7DeSBJqdzSkZiQmkDtnPAn4KkZ7djH3wmY=";
+  };
+
+  cargoHash = "sha256-+Vayvr53jxs2bRGa/8TWmRdcOEzIYsrY8dg1Z0Dgbm0=";
+
+  nativeBuildInputs = [ pkg-config ] ++ lib.optionals stdenv.cc.isClang [ rustPlatform.bindgenHook ];
+
+  # there are no tests
+  doCheck = false;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Nushell plugin for parsing Hashicorp Configuration Language files";
+    mainProgram = "nu_plugin_hcl";
+    homepage = "https://github.com/Yethal/nu_plugin_hcl";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ yethal ];
+  };
+})
diff --git a/pkgs/by-name/nu/nushell/plugins/highlight/package.nix b/pkgs/by-name/nu/nushell/plugins/highlight/package.nix
new file mode 100644
index 000000000000..3b6ac7f9588c
--- /dev/null
+++ b/pkgs/by-name/nu/nushell/plugins/highlight/package.nix
@@ -0,0 +1,38 @@
+{
+  stdenv,
+  lib,
+  rustPlatform,
+  pkg-config,
+  nix-update-script,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "nu_plugin_highlight";
+  version = "1.4.15+0.113.1";
+
+  src = fetchFromGitHub {
+    owner = "cptpiepmatz";
+    repo = "nu-plugin-highlight";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-zJYbtGpQU0CrAu7sEQWv06hJj/PCD/iYCLOLrNmsL5U=";
+    fetchSubmodules = true;
+  };
+
+  cargoHash = "sha256-oJtmmKRylOZQjBBifvWBx7ikwK2inGg8rGb/rPZ/t/s=";
+
+  nativeBuildInputs = [ pkg-config ] ++ lib.optionals stdenv.cc.isClang [ rustPlatform.bindgenHook ];
+
+  # there are no tests
+  doCheck = false;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "`nushell` plugin for syntax highlighting";
+    mainProgram = "nu_plugin_highlight";
+    homepage = "https://github.com/cptpiepmatz/nu-plugin-highlight";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ mgttlinger ];
+  };
+})
diff --git a/pkgs/by-name/nu/nushell/plugins/net/package.nix b/pkgs/by-name/nu/nushell/plugins/net/package.nix
new file mode 100644
index 000000000000..6e8314d80937
--- /dev/null
+++ b/pkgs/by-name/nu/nushell/plugins/net/package.nix
@@ -0,0 +1,39 @@
+{
+  stdenv,
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "nu_plugin_net";
+  version = "1.10.0";
+
+  src = fetchFromGitHub {
+    owner = "fennewald";
+    repo = "nu_plugin_net";
+    tag = finalAttrs.version;
+    hash = "sha256-HiNydU40FprxVmRRZtnXom2kFYI04mbeuGTq8+BMh7o=";
+  };
+
+  cargoHash = "sha256-tq0XqY2B7tC2ep8vH6T3nkAqxqhniqzYnhbkfB3SbHU=";
+
+  nativeBuildInputs = lib.optionals stdenv.cc.isClang [ rustPlatform.bindgenHook ];
+
+  # there are no tests
+  doCheck = false;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Nushell plugin to list system network interfaces";
+    homepage = "https://github.com/fennewald/nu_plugin_net";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ happysalada ];
+    mainProgram = "nu_plugin_net";
+    # "Plugin `net` is compiled for nushell version 0.104.0, which is not
+    # compatible with version 0.105.1"
+    broken = true;
+  };
+})
diff --git a/pkgs/by-name/nu/nushell/plugins/polars/package.nix b/pkgs/by-name/nu/nushell/plugins/polars/package.nix
new file mode 100644
index 000000000000..bfd1aeba1821
--- /dev/null
+++ b/pkgs/by-name/nu/nushell/plugins/polars/package.nix
@@ -0,0 +1,36 @@
+{
+  stdenv,
+  lib,
+  rustPlatform,
+  openssl,
+  nushell,
+  pkg-config,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "nu_plugin_polars";
+  inherit (nushell) version src cargoHash;
+
+  nativeBuildInputs = [ pkg-config ] ++ lib.optionals stdenv.cc.isClang [ rustPlatform.bindgenHook ];
+  buildInputs = [ openssl ];
+
+  buildAndTestSubdir = "crates/nu_plugin_polars";
+
+  checkFlags = [
+    "--skip=dataframe::command::core::to_repr::test::test_examples"
+  ];
+
+  passthru.updateScript = nix-update-script {
+    # Skip the version check and only check the hash because we inherit version from nushell.
+    extraArgs = [ "--version=skip" ];
+  };
+
+  meta = {
+    description = "Nushell dataframe plugin commands based on polars";
+    mainProgram = "nu_plugin_polars";
+    homepage = "https://github.com/nushell/nushell/tree/${finalAttrs.version}/crates/nu_plugin_polars";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ joaquintrinanes ];
+  };
+})
diff --git a/pkgs/by-name/nu/nushell/plugins/query/package.nix b/pkgs/by-name/nu/nushell/plugins/query/package.nix
new file mode 100644
index 000000000000..d9362abb8583
--- /dev/null
+++ b/pkgs/by-name/nu/nushell/plugins/query/package.nix
@@ -0,0 +1,38 @@
+{
+  stdenv,
+  lib,
+  rustPlatform,
+  nushell,
+  nix-update-script,
+  pkg-config,
+  openssl,
+  curl,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "nu_plugin_query";
+  inherit (nushell) version src cargoHash;
+
+  nativeBuildInputs = [ pkg-config ] ++ lib.optionals stdenv.cc.isClang [ rustPlatform.bindgenHook ];
+  buildInputs = [
+    openssl
+    curl
+  ];
+
+  buildAndTestSubdir = "crates/nu_plugin_query";
+
+  passthru.updateScript = nix-update-script {
+    # Skip the version check and only check the hash because we inherit version from nushell.
+    extraArgs = [ "--version=skip" ];
+  };
+
+  meta = {
+    description = "Nushell plugin to query JSON, XML, and various web data";
+    mainProgram = "nu_plugin_query";
+    homepage = "https://github.com/nushell/nushell/tree/${finalAttrs.version}/crates/nu_plugin_query";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      happysalada
+    ];
+  };
+})
diff --git a/pkgs/by-name/nu/nushell/plugins/semver/package.nix b/pkgs/by-name/nu/nushell/plugins/semver/package.nix
new file mode 100644
index 000000000000..dbddc5a9d324
--- /dev/null
+++ b/pkgs/by-name/nu/nushell/plugins/semver/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "nu_plugin_semver";
+  version = "0.11.17";
+
+  src = fetchFromGitHub {
+    owner = "abusch";
+    repo = "nu_plugin_semver";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-GJ3B7dENuSEZSkHV42plt7tsGLZPqqXCO3c/0ILZQ1Y=";
+  };
+
+  cargoHash = "sha256-U3wwXtvnHfbxfH5awVJbSI4OaVd/c/TsQHzaUljw99o=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Nushell plugin to work with semver versions";
+    homepage = "https://github.com/abusch/nu_plugin_semver";
+    changelog = "https://github.com/abusch/nu_plugin_semver/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ koffydrop ];
+    mainProgram = "nu_plugin_semver";
+  };
+})
diff --git a/pkgs/by-name/nu/nushell/plugins/skim/package.nix b/pkgs/by-name/nu/nushell/plugins/skim/package.nix
new file mode 100644
index 000000000000..ac2910848e8d
--- /dev/null
+++ b/pkgs/by-name/nu/nushell/plugins/skim/package.nix
@@ -0,0 +1,33 @@
+{
+  stdenv,
+  lib,
+  rustPlatform,
+  nix-update-script,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "nu_plugin_skim";
+  version = "0.29.1";
+
+  src = fetchFromGitHub {
+    owner = "idanarye";
+    repo = "nu_plugin_skim";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Ddnn5H2NjYuv+7v4JxT56pq5Kr7N8yv+NG5gYITf4qc=";
+  };
+
+  cargoHash = "sha256-ZYG8nIh/nQ3nRGkN3pnU6j7BMR5fOx/qOYppdZdfXe0=";
+
+  nativeBuildInputs = lib.optionals stdenv.cc.isClang [ rustPlatform.bindgenHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Nushell plugin that adds integrates the skim fuzzy finder";
+    mainProgram = "nu_plugin_skim";
+    homepage = "https://github.com/idanarye/nu_plugin_skim";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ aftix ];
+  };
+})
diff --git a/pkgs/by-name/nu/nushell/plugins/units/package.nix b/pkgs/by-name/nu/nushell/plugins/units/package.nix
new file mode 100644
index 000000000000..021ebe374490
--- /dev/null
+++ b/pkgs/by-name/nu/nushell/plugins/units/package.nix
@@ -0,0 +1,35 @@
+{
+  stdenv,
+  lib,
+  rustPlatform,
+  pkg-config,
+  nix-update-script,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "nu_plugin_units";
+  version = "0.1.7";
+
+  src = fetchFromGitHub {
+    owner = "JosephTLyons";
+    repo = "nu_plugin_units";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-4donh0UlBbaEwgDxUECKTPWGLuAc9KUmrRty2Ob7ZMA=";
+  };
+
+  cargoHash = "sha256-MjalDrjJTAHay9zcPhA8br2tOkkIzE4etL+yF5MKetY=";
+
+  nativeBuildInputs = [ pkg-config ] ++ lib.optionals stdenv.cc.isClang [ rustPlatform.bindgenHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Nushell plugin for easily converting between common units";
+    mainProgram = "nu_plugin_units";
+    homepage = "https://github.com/JosephTLyons/nu_plugin_units";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ mgttlinger ];
+    broken = true;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b386c283abcd..f3b89195f115 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7912,25 +7912,7 @@ with pkgs;
       inherit modules;
     };
 
-  nushellPlugins = recurseIntoAttrs {
-    gstat = callPackage ../by-name/nu/nushell-plugin-gstat/package.nix { };
-    bson = callPackage ../by-name/nu/nushell-plugin-bson/package.nix { };
-    formats = callPackage ../by-name/nu/nushell-plugin-formats/package.nix { };
-    polars = callPackage ../by-name/nu/nushell-plugin-polars/package.nix { };
-    query = callPackage ../by-name/nu/nushell-plugin-query/package.nix { };
-    net = callPackage ../by-name/nu/nushell-plugin-net/package.nix { };
-    units = callPackage ../by-name/nu/nushell-plugin-units/package.nix { };
-    highlight = callPackage ../by-name/nu/nushell-plugin-highlight/package.nix { };
-    dbus = callPackage ../by-name/nu/nushell-plugin-dbus/package.nix {
-      inherit dbus;
-    };
-    skim = callPackage ../by-name/nu/nushell-plugin-skim/package.nix { };
-    semver = callPackage ../by-name/nu/nushell-plugin-semver/package.nix { };
-    hcl = callPackage ../by-name/nu/nushell-plugin-hcl/package.nix { };
-    desktop_notifications =
-      callPackage ../by-name/nu/nushell-plugin-desktop_notifications/package.nix
-        { };
-  };
+  nushellPlugins = recurseIntoAttrs (callPackage ../by-name/nu/nushell/plugins { });
 
   net-tools =
     # some platforms refer back to this from unixtools, so this is needed to
