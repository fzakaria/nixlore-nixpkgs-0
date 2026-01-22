From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nushellPlugins: move to new package set location
Date: Thu, 22 Jan 2026 04:52:38 +0000
Message-ID: <482543.patch.d04fadb866d5@nixpkgs.nixlore.dev>
In-Reply-To: <482543@nixpkgs.nixlore.dev>
References: <482543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482543/commits/d04fadb866d5e52cb6c032df7944c60bd5a0b1f0
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/sets/nushellPlugins/dbus/package.nix     | 40 +++++++++++
 .../desktop_notifications/package.nix         | 31 +++++++++
 pkgs/sets/nushellPlugins/formats/package.nix  | 32 +++++++++
 pkgs/sets/nushellPlugins/gstat/package.nix    | 34 ++++++++++
 pkgs/sets/nushellPlugins/hcl/package.nix      | 37 ++++++++++
 .../sets/nushellPlugins/highlight/package.nix | 38 +++++++++++
 pkgs/sets/nushellPlugins/net/package.nix      | 39 +++++++++++
 pkgs/sets/nushellPlugins/packageset.nix       | 54 +++++++++++++++
 pkgs/sets/nushellPlugins/polars/package.nix   | 36 ++++++++++
 pkgs/sets/nushellPlugins/query/package.nix    | 38 +++++++++++
 pkgs/sets/nushellPlugins/semver/package.nix   | 31 +++++++++
 pkgs/sets/nushellPlugins/skim/package.nix     | 33 +++++++++
 pkgs/sets/nushellPlugins/units/package.nix    | 35 ++++++++++
 pkgs/shells/nushell/plugins/dbus.nix          | 40 -----------
 pkgs/shells/nushell/plugins/default.nix       | 67 -------------------
 .../nushell/plugins/desktop_notifications.nix | 31 ---------
 pkgs/shells/nushell/plugins/formats.nix       | 32 ---------
 pkgs/shells/nushell/plugins/gstat.nix         | 34 ----------
 pkgs/shells/nushell/plugins/hcl.nix           | 37 ----------
 pkgs/shells/nushell/plugins/highlight.nix     | 38 -----------
 pkgs/shells/nushell/plugins/net.nix           | 39 -----------
 pkgs/shells/nushell/plugins/polars.nix        | 36 ----------
 pkgs/shells/nushell/plugins/query.nix         | 38 -----------
 pkgs/shells/nushell/plugins/semver.nix        | 31 ---------
 pkgs/shells/nushell/plugins/skim.nix          | 33 ---------
 pkgs/shells/nushell/plugins/units.nix         | 35 ----------
 pkgs/top-level/all-packages.nix               |  5 --
 27 files changed, 478 insertions(+), 496 deletions(-)
 create mode 100644 pkgs/sets/nushellPlugins/dbus/package.nix
 create mode 100644 pkgs/sets/nushellPlugins/desktop_notifications/package.nix
 create mode 100644 pkgs/sets/nushellPlugins/formats/package.nix
 create mode 100644 pkgs/sets/nushellPlugins/gstat/package.nix
 create mode 100644 pkgs/sets/nushellPlugins/hcl/package.nix
 create mode 100644 pkgs/sets/nushellPlugins/highlight/package.nix
 create mode 100644 pkgs/sets/nushellPlugins/net/package.nix
 create mode 100644 pkgs/sets/nushellPlugins/packageset.nix
 create mode 100644 pkgs/sets/nushellPlugins/polars/package.nix
 create mode 100644 pkgs/sets/nushellPlugins/query/package.nix
 create mode 100644 pkgs/sets/nushellPlugins/semver/package.nix
 create mode 100644 pkgs/sets/nushellPlugins/skim/package.nix
 create mode 100644 pkgs/sets/nushellPlugins/units/package.nix
 delete mode 100644 pkgs/shells/nushell/plugins/dbus.nix
 delete mode 100644 pkgs/shells/nushell/plugins/default.nix
 delete mode 100644 pkgs/shells/nushell/plugins/desktop_notifications.nix
 delete mode 100644 pkgs/shells/nushell/plugins/formats.nix
 delete mode 100644 pkgs/shells/nushell/plugins/gstat.nix
 delete mode 100644 pkgs/shells/nushell/plugins/hcl.nix
 delete mode 100644 pkgs/shells/nushell/plugins/highlight.nix
 delete mode 100644 pkgs/shells/nushell/plugins/net.nix
 delete mode 100644 pkgs/shells/nushell/plugins/polars.nix
 delete mode 100644 pkgs/shells/nushell/plugins/query.nix
 delete mode 100644 pkgs/shells/nushell/plugins/semver.nix
 delete mode 100644 pkgs/shells/nushell/plugins/skim.nix
 delete mode 100644 pkgs/shells/nushell/plugins/units.nix

diff --git a/pkgs/sets/nushellPlugins/dbus/package.nix b/pkgs/sets/nushellPlugins/dbus/package.nix
new file mode 100644
index 000000000000..a1568086436c
--- /dev/null
+++ b/pkgs/sets/nushellPlugins/dbus/package.nix
@@ -0,0 +1,40 @@
+{
+  stdenv,
+  lib,
+  rustPlatform,
+  pkg-config,
+  nix-update-script,
+  fetchFromGitHub,
+  pkgs,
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
+  buildInputs = [ pkgs.dbus ];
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
diff --git a/pkgs/sets/nushellPlugins/desktop_notifications/package.nix b/pkgs/sets/nushellPlugins/desktop_notifications/package.nix
new file mode 100644
index 000000000000..6886e659903f
--- /dev/null
+++ b/pkgs/sets/nushellPlugins/desktop_notifications/package.nix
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
+  version = "0.108.0";
+
+  src = fetchFromGitHub {
+    owner = "FMotalleb";
+    repo = "nu_plugin_desktop_notifications";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-9NkWPoTdMxFlI/BkP8w0ltC6UVh3/tg9gjwBuS3k/Cg=";
+  };
+
+  cargoHash = "sha256-GK6ytH/SDHh6GlLrSA2oJLza1tvYOUp4cR5CM6bloz8=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Nushell plugin for sending desktop notifications";
+    mainProgram = "nu_plugin_desktop_notifications";
+    homepage = "https://github.com/FMotalleb/nu_plugin_desktop_notifications";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ timon ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/sets/nushellPlugins/formats/package.nix b/pkgs/sets/nushellPlugins/formats/package.nix
new file mode 100644
index 000000000000..d008f8e9bb59
--- /dev/null
+++ b/pkgs/sets/nushellPlugins/formats/package.nix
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
diff --git a/pkgs/sets/nushellPlugins/gstat/package.nix b/pkgs/sets/nushellPlugins/gstat/package.nix
new file mode 100644
index 000000000000..761c6d1c1fb2
--- /dev/null
+++ b/pkgs/sets/nushellPlugins/gstat/package.nix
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
diff --git a/pkgs/sets/nushellPlugins/hcl/package.nix b/pkgs/sets/nushellPlugins/hcl/package.nix
new file mode 100644
index 000000000000..8576fe1cfb26
--- /dev/null
+++ b/pkgs/sets/nushellPlugins/hcl/package.nix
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
+  version = "0.108.0";
+
+  src = fetchFromGitHub {
+    owner = "Yethal";
+    repo = "nu_plugin_hcl";
+    tag = finalAttrs.version;
+    hash = "sha256-WyZ8uSYWNzurqpE+BP0hKsknurP7Iyf5L8Y5DjVQZsA=";
+  };
+
+  cargoHash = "sha256-2b/0B9W01gGuGc482DYQSbRR2LLZXQxUG2fYB5TklPQ=";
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
diff --git a/pkgs/sets/nushellPlugins/highlight/package.nix b/pkgs/sets/nushellPlugins/highlight/package.nix
new file mode 100644
index 000000000000..2c119c71a676
--- /dev/null
+++ b/pkgs/sets/nushellPlugins/highlight/package.nix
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
+  version = "1.4.10+0.108.0";
+
+  src = fetchFromGitHub {
+    owner = "cptpiepmatz";
+    repo = "nu-plugin-highlight";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ynvLvGMxFiYOYGPDdlv1509lWU5DpfBK9Mwa9gLeHsI=";
+    fetchSubmodules = true;
+  };
+
+  cargoHash = "sha256-Xq7ctnzcrSPzo3M3p3Vxtj0U0U9Miw+2VuyYs6P3GlQ=";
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
diff --git a/pkgs/sets/nushellPlugins/net/package.nix b/pkgs/sets/nushellPlugins/net/package.nix
new file mode 100644
index 000000000000..6e8314d80937
--- /dev/null
+++ b/pkgs/sets/nushellPlugins/net/package.nix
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
diff --git a/pkgs/sets/nushellPlugins/packageset.nix b/pkgs/sets/nushellPlugins/packageset.nix
new file mode 100644
index 000000000000..f8b385a4755e
--- /dev/null
+++ b/pkgs/sets/nushellPlugins/packageset.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  config,
+  newScope,
+  dbus,
+  versionCheckHook,
+  nushell,
+  runCommand,
+}:
+lib.makeScope newScope (
+  self:
+
+  lib.mapAttrs
+    (
+      _n: p:
+      let
+        # add two checks:
+        # - `versionCheckhook`, checks wether it's a binary that is able to
+        #   display its own version
+        # - A check which loads the plugin into the current version of nushell,
+        #   to detect incompatibilities (plugins are compiled for very specific
+        #   versions of nushell). If this fails, either update the plugin or mark
+        #   as broken.
+        withChecks = p.overrideAttrs (
+          final: _prev: {
+            doInstallCheck = true;
+            nativeInstallCheckInputs = [ versionCheckHook ];
+
+            passthru.tests.loadCheck =
+              let
+                nu = lib.getExe nushell;
+                plugin = lib.getExe withChecks;
+              in
+              runCommand "test-load-${final.pname}" { } ''
+                touch $out
+                ${nu} -n -c "plugin add --plugin-config $out ${plugin}"
+                ${nu} -n -c "plugin use --plugin-config $out ${plugin}"
+              '';
+          }
+        );
+      in
+      withChecks
+    )
+    (
+      (lib.pipe ./. [
+        builtins.readDir
+        (lib.filterAttrs (name: _: lib.pathIsRegularFile ./${name}/package.nix))
+        (builtins.mapAttrs (name: _: self.callPackage ./${name}/package.nix { }))
+      ])
+      // lib.optionalAttrs config.allowAliases {
+        regex = throw "`nu_plugin_regex` is no longer compatible with the current Nushell release.";
+      }
+    )
+)
diff --git a/pkgs/sets/nushellPlugins/polars/package.nix b/pkgs/sets/nushellPlugins/polars/package.nix
new file mode 100644
index 000000000000..bfd1aeba1821
--- /dev/null
+++ b/pkgs/sets/nushellPlugins/polars/package.nix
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
diff --git a/pkgs/sets/nushellPlugins/query/package.nix b/pkgs/sets/nushellPlugins/query/package.nix
new file mode 100644
index 000000000000..d9362abb8583
--- /dev/null
+++ b/pkgs/sets/nushellPlugins/query/package.nix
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
diff --git a/pkgs/sets/nushellPlugins/semver/package.nix b/pkgs/sets/nushellPlugins/semver/package.nix
new file mode 100644
index 000000000000..131106f8c63b
--- /dev/null
+++ b/pkgs/sets/nushellPlugins/semver/package.nix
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
+  version = "0.11.8";
+
+  src = fetchFromGitHub {
+    owner = "abusch";
+    repo = "nu_plugin_semver";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ui9zyE5g4LiU2+Csv4p0D61fmPXaDMhnpQ34ggEg3eA=";
+  };
+
+  cargoHash = "sha256-5W0GbKz18rQ+3TjNanzV4H4LE/7TLZ+8/FbGHffE2RY=";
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
diff --git a/pkgs/sets/nushellPlugins/skim/package.nix b/pkgs/sets/nushellPlugins/skim/package.nix
new file mode 100644
index 000000000000..80060c2ea7a4
--- /dev/null
+++ b/pkgs/sets/nushellPlugins/skim/package.nix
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
+  version = "0.20.1";
+
+  src = fetchFromGitHub {
+    owner = "idanarye";
+    repo = "nu_plugin_skim";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-2CqgtV2DnBd8HqnRdZRiT14aw+meaX4A3ndTGvbsMfo=";
+  };
+
+  cargoHash = "sha256-3Kua+gZl4Ff6jfSNyEVDbPVH4YfGXhwtuEjcUADecQE=";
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
diff --git a/pkgs/sets/nushellPlugins/units/package.nix b/pkgs/sets/nushellPlugins/units/package.nix
new file mode 100644
index 000000000000..021ebe374490
--- /dev/null
+++ b/pkgs/sets/nushellPlugins/units/package.nix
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
diff --git a/pkgs/shells/nushell/plugins/dbus.nix b/pkgs/shells/nushell/plugins/dbus.nix
deleted file mode 100644
index d989b61def66..000000000000
--- a/pkgs/shells/nushell/plugins/dbus.nix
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
diff --git a/pkgs/shells/nushell/plugins/default.nix b/pkgs/shells/nushell/plugins/default.nix
deleted file mode 100644
index b8424c75b3bf..000000000000
--- a/pkgs/shells/nushell/plugins/default.nix
+++ /dev/null
@@ -1,67 +0,0 @@
-{
-  lib,
-  config,
-  newScope,
-  dbus,
-  versionCheckHook,
-  nushell,
-  runCommand,
-}:
-
-lib.makeScope newScope (
-  self:
-
-  lib.mapAttrs
-    (
-      _n: p:
-      let
-        # add two checks:
-        # - `versionCheckhook`, checks wether it's a binary that is able to
-        #   display its own version
-        # - A check which loads the plugin into the current version of nushell,
-        #   to detect incompatibilities (plugins are compiled for very specific
-        #   versions of nushell). If this fails, either update the plugin or mark
-        #   as broken.
-        withChecks = p.overrideAttrs (
-          final: _prev: {
-            doInstallCheck = true;
-            nativeInstallCheckInputs = [ versionCheckHook ];
-
-            passthru.tests.loadCheck =
-              let
-                nu = lib.getExe nushell;
-                plugin = lib.getExe withChecks;
-              in
-              runCommand "test-load-${final.pname}" { } ''
-                touch $out
-                ${nu} -n -c "plugin add --plugin-config $out ${plugin}"
-                ${nu} -n -c "plugin use --plugin-config $out ${plugin}"
-              '';
-          }
-        );
-      in
-      withChecks
-    )
-    (
-      with self;
-      {
-        gstat = callPackage ./gstat.nix { };
-        formats = callPackage ./formats.nix { };
-        polars = callPackage ./polars.nix { };
-        query = callPackage ./query.nix { };
-        net = callPackage ./net.nix { };
-        units = callPackage ./units.nix { };
-        highlight = callPackage ./highlight.nix { };
-        dbus = callPackage ./dbus.nix {
-          inherit dbus;
-        };
-        skim = callPackage ./skim.nix { };
-        semver = callPackage ./semver.nix { };
-        hcl = callPackage ./hcl.nix { };
-        desktop_notifications = callPackage ./desktop_notifications.nix { };
-      }
-      // lib.optionalAttrs config.allowAliases {
-        regex = throw "`nu_plugin_regex` is no longer compatible with the current Nushell release.";
-      }
-    )
-)
diff --git a/pkgs/shells/nushell/plugins/desktop_notifications.nix b/pkgs/shells/nushell/plugins/desktop_notifications.nix
deleted file mode 100644
index 6886e659903f..000000000000
--- a/pkgs/shells/nushell/plugins/desktop_notifications.nix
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
-  version = "0.108.0";
-
-  src = fetchFromGitHub {
-    owner = "FMotalleb";
-    repo = "nu_plugin_desktop_notifications";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-9NkWPoTdMxFlI/BkP8w0ltC6UVh3/tg9gjwBuS3k/Cg=";
-  };
-
-  cargoHash = "sha256-GK6ytH/SDHh6GlLrSA2oJLza1tvYOUp4cR5CM6bloz8=";
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Nushell plugin for sending desktop notifications";
-    mainProgram = "nu_plugin_desktop_notifications";
-    homepage = "https://github.com/FMotalleb/nu_plugin_desktop_notifications";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ timon ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/shells/nushell/plugins/formats.nix b/pkgs/shells/nushell/plugins/formats.nix
deleted file mode 100644
index d008f8e9bb59..000000000000
--- a/pkgs/shells/nushell/plugins/formats.nix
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
diff --git a/pkgs/shells/nushell/plugins/gstat.nix b/pkgs/shells/nushell/plugins/gstat.nix
deleted file mode 100644
index 761c6d1c1fb2..000000000000
--- a/pkgs/shells/nushell/plugins/gstat.nix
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
diff --git a/pkgs/shells/nushell/plugins/hcl.nix b/pkgs/shells/nushell/plugins/hcl.nix
deleted file mode 100644
index 8576fe1cfb26..000000000000
--- a/pkgs/shells/nushell/plugins/hcl.nix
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
-  version = "0.108.0";
-
-  src = fetchFromGitHub {
-    owner = "Yethal";
-    repo = "nu_plugin_hcl";
-    tag = finalAttrs.version;
-    hash = "sha256-WyZ8uSYWNzurqpE+BP0hKsknurP7Iyf5L8Y5DjVQZsA=";
-  };
-
-  cargoHash = "sha256-2b/0B9W01gGuGc482DYQSbRR2LLZXQxUG2fYB5TklPQ=";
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
diff --git a/pkgs/shells/nushell/plugins/highlight.nix b/pkgs/shells/nushell/plugins/highlight.nix
deleted file mode 100644
index 2c119c71a676..000000000000
--- a/pkgs/shells/nushell/plugins/highlight.nix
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
-  version = "1.4.10+0.108.0";
-
-  src = fetchFromGitHub {
-    owner = "cptpiepmatz";
-    repo = "nu-plugin-highlight";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-ynvLvGMxFiYOYGPDdlv1509lWU5DpfBK9Mwa9gLeHsI=";
-    fetchSubmodules = true;
-  };
-
-  cargoHash = "sha256-Xq7ctnzcrSPzo3M3p3Vxtj0U0U9Miw+2VuyYs6P3GlQ=";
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
diff --git a/pkgs/shells/nushell/plugins/net.nix b/pkgs/shells/nushell/plugins/net.nix
deleted file mode 100644
index 6e8314d80937..000000000000
--- a/pkgs/shells/nushell/plugins/net.nix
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
diff --git a/pkgs/shells/nushell/plugins/polars.nix b/pkgs/shells/nushell/plugins/polars.nix
deleted file mode 100644
index bfd1aeba1821..000000000000
--- a/pkgs/shells/nushell/plugins/polars.nix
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
diff --git a/pkgs/shells/nushell/plugins/query.nix b/pkgs/shells/nushell/plugins/query.nix
deleted file mode 100644
index d9362abb8583..000000000000
--- a/pkgs/shells/nushell/plugins/query.nix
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
diff --git a/pkgs/shells/nushell/plugins/semver.nix b/pkgs/shells/nushell/plugins/semver.nix
deleted file mode 100644
index 131106f8c63b..000000000000
--- a/pkgs/shells/nushell/plugins/semver.nix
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
-  version = "0.11.8";
-
-  src = fetchFromGitHub {
-    owner = "abusch";
-    repo = "nu_plugin_semver";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-ui9zyE5g4LiU2+Csv4p0D61fmPXaDMhnpQ34ggEg3eA=";
-  };
-
-  cargoHash = "sha256-5W0GbKz18rQ+3TjNanzV4H4LE/7TLZ+8/FbGHffE2RY=";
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
diff --git a/pkgs/shells/nushell/plugins/skim.nix b/pkgs/shells/nushell/plugins/skim.nix
deleted file mode 100644
index 80060c2ea7a4..000000000000
--- a/pkgs/shells/nushell/plugins/skim.nix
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
-  version = "0.20.1";
-
-  src = fetchFromGitHub {
-    owner = "idanarye";
-    repo = "nu_plugin_skim";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-2CqgtV2DnBd8HqnRdZRiT14aw+meaX4A3ndTGvbsMfo=";
-  };
-
-  cargoHash = "sha256-3Kua+gZl4Ff6jfSNyEVDbPVH4YfGXhwtuEjcUADecQE=";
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
diff --git a/pkgs/shells/nushell/plugins/units.nix b/pkgs/shells/nushell/plugins/units.nix
deleted file mode 100644
index 021ebe374490..000000000000
--- a/pkgs/shells/nushell/plugins/units.nix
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
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5f9b94ddd5e1..aa05b0b6f651 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9459,11 +9459,6 @@ with pkgs;
 
   nushell = callPackage ../shells/nushell { };
 
-  nushellPlugins = recurseIntoAttrs (
-    callPackage ../shells/nushell/plugins {
-    }
-  );
-
   net-tools =
     # some platforms refer back to this from unixtools, so this is needed to
     # break the cycle
