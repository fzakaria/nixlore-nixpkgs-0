From: "VuiMuich" <vuimuich@quantentunnel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nushell: move frome `pkgs/shells/nushell` to `pkgs/by-name/nu/nushell`
Date: Fri, 23 Jan 2026 08:22:43 +0000
Message-ID: <482961.patch.2c0617ed829b@nixpkgs.nixlore.dev>
In-Reply-To: <482961@nixpkgs.nixlore.dev>
References: <482961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482961/commits/2c0617ed829b799c7e1b49b1e3c01ddba16d3db9
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nu/nushell-plugin-dbus/package.nix        |  40 +++++++
 .../package.nix                               |  31 +++++
 .../nu/nushell-plugin-formats/package.nix     |  32 +++++
 .../nu/nushell-plugin-gstat/package.nix       |  34 ++++++
 .../by-name/nu/nushell-plugin-hcl/package.nix |  37 ++++++
 .../nu/nushell-plugin-highlight/package.nix   |  38 ++++++
 .../by-name/nu/nushell-plugin-net/package.nix |  39 +++++++
 .../nu/nushell-plugin-polars/package.nix      |  36 ++++++
 .../nu/nushell-plugin-query/package.nix       |  38 ++++++
 .../nu/nushell-plugin-semver/package.nix      |  31 +++++
 .../nu/nushell-plugin-skim/package.nix        |  33 ++++++
 .../nu/nushell-plugin-units/package.nix       |  35 ++++++
 pkgs/by-name/nu/nushell/package.nix           | 109 ++++++++++++++++++
 pkgs/shells/nushell/default.nix               | 109 ------------------
 pkgs/shells/nushell/plugins/dbus.nix          |  40 -------
 pkgs/shells/nushell/plugins/default.nix       |  67 -----------
 .../nushell/plugins/desktop_notifications.nix |  31 -----
 pkgs/shells/nushell/plugins/formats.nix       |  32 -----
 pkgs/shells/nushell/plugins/gstat.nix         |  34 ------
 pkgs/shells/nushell/plugins/hcl.nix           |  37 ------
 pkgs/shells/nushell/plugins/highlight.nix     |  38 ------
 pkgs/shells/nushell/plugins/net.nix           |  39 -------
 pkgs/shells/nushell/plugins/polars.nix        |  36 ------
 pkgs/shells/nushell/plugins/query.nix         |  38 ------
 pkgs/shells/nushell/plugins/semver.nix        |  31 -----
 pkgs/shells/nushell/plugins/skim.nix          |  33 ------
 pkgs/shells/nushell/plugins/units.nix         |  35 ------
 pkgs/top-level/all-packages.nix               |  24 +++-
 28 files changed, 551 insertions(+), 606 deletions(-)
 create mode 100644 pkgs/by-name/nu/nushell-plugin-dbus/package.nix
 create mode 100644 pkgs/by-name/nu/nushell-plugin-desktop_notifications/package.nix
 create mode 100644 pkgs/by-name/nu/nushell-plugin-formats/package.nix
 create mode 100644 pkgs/by-name/nu/nushell-plugin-gstat/package.nix
 create mode 100644 pkgs/by-name/nu/nushell-plugin-hcl/package.nix
 create mode 100644 pkgs/by-name/nu/nushell-plugin-highlight/package.nix
 create mode 100644 pkgs/by-name/nu/nushell-plugin-net/package.nix
 create mode 100644 pkgs/by-name/nu/nushell-plugin-polars/package.nix
 create mode 100644 pkgs/by-name/nu/nushell-plugin-query/package.nix
 create mode 100644 pkgs/by-name/nu/nushell-plugin-semver/package.nix
 create mode 100644 pkgs/by-name/nu/nushell-plugin-skim/package.nix
 create mode 100644 pkgs/by-name/nu/nushell-plugin-units/package.nix
 create mode 100644 pkgs/by-name/nu/nushell/package.nix
 delete mode 100644 pkgs/shells/nushell/default.nix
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

diff --git a/pkgs/by-name/nu/nushell-plugin-dbus/package.nix b/pkgs/by-name/nu/nushell-plugin-dbus/package.nix
new file mode 100644
index 000000000000..d989b61def66
--- /dev/null
+++ b/pkgs/by-name/nu/nushell-plugin-dbus/package.nix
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
diff --git a/pkgs/by-name/nu/nushell-plugin-desktop_notifications/package.nix b/pkgs/by-name/nu/nushell-plugin-desktop_notifications/package.nix
new file mode 100644
index 000000000000..6886e659903f
--- /dev/null
+++ b/pkgs/by-name/nu/nushell-plugin-desktop_notifications/package.nix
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
diff --git a/pkgs/by-name/nu/nushell-plugin-formats/package.nix b/pkgs/by-name/nu/nushell-plugin-formats/package.nix
new file mode 100644
index 000000000000..d008f8e9bb59
--- /dev/null
+++ b/pkgs/by-name/nu/nushell-plugin-formats/package.nix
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
diff --git a/pkgs/by-name/nu/nushell-plugin-gstat/package.nix b/pkgs/by-name/nu/nushell-plugin-gstat/package.nix
new file mode 100644
index 000000000000..761c6d1c1fb2
--- /dev/null
+++ b/pkgs/by-name/nu/nushell-plugin-gstat/package.nix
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
diff --git a/pkgs/by-name/nu/nushell-plugin-hcl/package.nix b/pkgs/by-name/nu/nushell-plugin-hcl/package.nix
new file mode 100644
index 000000000000..8576fe1cfb26
--- /dev/null
+++ b/pkgs/by-name/nu/nushell-plugin-hcl/package.nix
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
diff --git a/pkgs/by-name/nu/nushell-plugin-highlight/package.nix b/pkgs/by-name/nu/nushell-plugin-highlight/package.nix
new file mode 100644
index 000000000000..2c119c71a676
--- /dev/null
+++ b/pkgs/by-name/nu/nushell-plugin-highlight/package.nix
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
diff --git a/pkgs/by-name/nu/nushell-plugin-net/package.nix b/pkgs/by-name/nu/nushell-plugin-net/package.nix
new file mode 100644
index 000000000000..6e8314d80937
--- /dev/null
+++ b/pkgs/by-name/nu/nushell-plugin-net/package.nix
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
diff --git a/pkgs/by-name/nu/nushell-plugin-polars/package.nix b/pkgs/by-name/nu/nushell-plugin-polars/package.nix
new file mode 100644
index 000000000000..bfd1aeba1821
--- /dev/null
+++ b/pkgs/by-name/nu/nushell-plugin-polars/package.nix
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
diff --git a/pkgs/by-name/nu/nushell-plugin-query/package.nix b/pkgs/by-name/nu/nushell-plugin-query/package.nix
new file mode 100644
index 000000000000..d9362abb8583
--- /dev/null
+++ b/pkgs/by-name/nu/nushell-plugin-query/package.nix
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
diff --git a/pkgs/by-name/nu/nushell-plugin-semver/package.nix b/pkgs/by-name/nu/nushell-plugin-semver/package.nix
new file mode 100644
index 000000000000..131106f8c63b
--- /dev/null
+++ b/pkgs/by-name/nu/nushell-plugin-semver/package.nix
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
diff --git a/pkgs/by-name/nu/nushell-plugin-skim/package.nix b/pkgs/by-name/nu/nushell-plugin-skim/package.nix
new file mode 100644
index 000000000000..80060c2ea7a4
--- /dev/null
+++ b/pkgs/by-name/nu/nushell-plugin-skim/package.nix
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
diff --git a/pkgs/by-name/nu/nushell-plugin-units/package.nix b/pkgs/by-name/nu/nushell-plugin-units/package.nix
new file mode 100644
index 000000000000..021ebe374490
--- /dev/null
+++ b/pkgs/by-name/nu/nushell-plugin-units/package.nix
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
diff --git a/pkgs/by-name/nu/nushell/package.nix b/pkgs/by-name/nu/nushell/package.nix
new file mode 100644
index 000000000000..4e5a2f2b24b9
--- /dev/null
+++ b/pkgs/by-name/nu/nushell/package.nix
@@ -0,0 +1,109 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  openssl,
+  zlib,
+  zstd,
+  pkg-config,
+  python3,
+  libx11,
+  nghttp2,
+  libgit2,
+  withDefaultFeatures ? true,
+  additionalFeatures ? (p: p),
+  testers,
+  nushell,
+  nix-update-script,
+  curlMinimal,
+}:
+
+let
+  # NOTE: when updating this to a new non-patch version, please also try to
+  # update the plugins. Plugins only work if they are compiled for the same
+  # major/minor version.
+  version = "0.110.0";
+in
+rustPlatform.buildRustPackage {
+  pname = "nushell";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "nushell";
+    repo = "nushell";
+    tag = version;
+    hash = "sha256-iytTJZ70kg2Huwj/BSwDX4h9DVDTlJR2gEHAB2pGn/k=";
+  };
+
+  cargoHash = "sha256-a/N0a9ZVqXAjAl5Z7BdEsIp0He3h0S/owS0spEPb3KI=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ]
+  ++ lib.optionals (withDefaultFeatures && stdenv.hostPlatform.isLinux) [ python3 ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ rustPlatform.bindgenHook ];
+
+  buildInputs = [
+    zstd
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ zlib ]
+  ++ lib.optionals (withDefaultFeatures && stdenv.hostPlatform.isLinux) [ libx11 ]
+  ++ lib.optionals (withDefaultFeatures && stdenv.hostPlatform.isDarwin) [
+    nghttp2
+    libgit2
+  ];
+
+  buildNoDefaultFeatures = !withDefaultFeatures;
+  buildFeatures = additionalFeatures [ ];
+
+  preCheck = ''
+    export NU_TEST_LOCALE_OVERRIDE="en_US.UTF-8"
+  '';
+
+  checkPhase = ''
+    runHook preCheck
+    (
+      # The skipped tests all fail in the sandbox because in the nushell test playground,
+      # the tmp $HOME is not set, so nu falls back to looking up the passwd dir of the build
+      # user (/var/empty). The assertions however do respect the set $HOME.
+      set -x
+      HOME=$(mktemp -d) cargo test -j $NIX_BUILD_CORES --offline -- \
+        --test-threads=$NIX_BUILD_CORES \
+        --skip=repl::test_config_path::test_default_config_path \
+        --skip=repl::test_config_path::test_xdg_config_bad \
+        --skip=repl::test_config_path::test_xdg_config_empty ${lib.optionalString stdenv.hostPlatform.isDarwin ''
+          \
+                  --skip=plugins::config::some \
+                  --skip=plugins::stress_internals::test_exit_early_local_socket \
+                  --skip=plugins::stress_internals::test_failing_local_socket_fallback \
+                  --skip=plugins::stress_internals::test_local_socket
+        ''}
+    )
+    runHook postCheck
+  '';
+
+  checkInputs =
+    lib.optionals stdenv.hostPlatform.isDarwin [ curlMinimal ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [ openssl ];
+
+  passthru = {
+    shellPath = "/bin/nu";
+    tests.version = testers.testVersion {
+      package = nushell;
+    };
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Modern shell written in Rust";
+    homepage = "https://www.nushell.sh/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      johntitor
+      joaquintrinanes
+      ryan4yin
+    ];
+    mainProgram = "nu";
+  };
+}
diff --git a/pkgs/shells/nushell/default.nix b/pkgs/shells/nushell/default.nix
deleted file mode 100644
index 4e5a2f2b24b9..000000000000
--- a/pkgs/shells/nushell/default.nix
+++ /dev/null
@@ -1,109 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  rustPlatform,
-  openssl,
-  zlib,
-  zstd,
-  pkg-config,
-  python3,
-  libx11,
-  nghttp2,
-  libgit2,
-  withDefaultFeatures ? true,
-  additionalFeatures ? (p: p),
-  testers,
-  nushell,
-  nix-update-script,
-  curlMinimal,
-}:
-
-let
-  # NOTE: when updating this to a new non-patch version, please also try to
-  # update the plugins. Plugins only work if they are compiled for the same
-  # major/minor version.
-  version = "0.110.0";
-in
-rustPlatform.buildRustPackage {
-  pname = "nushell";
-  inherit version;
-
-  src = fetchFromGitHub {
-    owner = "nushell";
-    repo = "nushell";
-    tag = version;
-    hash = "sha256-iytTJZ70kg2Huwj/BSwDX4h9DVDTlJR2gEHAB2pGn/k=";
-  };
-
-  cargoHash = "sha256-a/N0a9ZVqXAjAl5Z7BdEsIp0He3h0S/owS0spEPb3KI=";
-
-  nativeBuildInputs = [
-    pkg-config
-  ]
-  ++ lib.optionals (withDefaultFeatures && stdenv.hostPlatform.isLinux) [ python3 ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [ rustPlatform.bindgenHook ];
-
-  buildInputs = [
-    zstd
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [ zlib ]
-  ++ lib.optionals (withDefaultFeatures && stdenv.hostPlatform.isLinux) [ libx11 ]
-  ++ lib.optionals (withDefaultFeatures && stdenv.hostPlatform.isDarwin) [
-    nghttp2
-    libgit2
-  ];
-
-  buildNoDefaultFeatures = !withDefaultFeatures;
-  buildFeatures = additionalFeatures [ ];
-
-  preCheck = ''
-    export NU_TEST_LOCALE_OVERRIDE="en_US.UTF-8"
-  '';
-
-  checkPhase = ''
-    runHook preCheck
-    (
-      # The skipped tests all fail in the sandbox because in the nushell test playground,
-      # the tmp $HOME is not set, so nu falls back to looking up the passwd dir of the build
-      # user (/var/empty). The assertions however do respect the set $HOME.
-      set -x
-      HOME=$(mktemp -d) cargo test -j $NIX_BUILD_CORES --offline -- \
-        --test-threads=$NIX_BUILD_CORES \
-        --skip=repl::test_config_path::test_default_config_path \
-        --skip=repl::test_config_path::test_xdg_config_bad \
-        --skip=repl::test_config_path::test_xdg_config_empty ${lib.optionalString stdenv.hostPlatform.isDarwin ''
-          \
-                  --skip=plugins::config::some \
-                  --skip=plugins::stress_internals::test_exit_early_local_socket \
-                  --skip=plugins::stress_internals::test_failing_local_socket_fallback \
-                  --skip=plugins::stress_internals::test_local_socket
-        ''}
-    )
-    runHook postCheck
-  '';
-
-  checkInputs =
-    lib.optionals stdenv.hostPlatform.isDarwin [ curlMinimal ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [ openssl ];
-
-  passthru = {
-    shellPath = "/bin/nu";
-    tests.version = testers.testVersion {
-      package = nushell;
-    };
-    updateScript = nix-update-script { };
-  };
-
-  meta = {
-    description = "Modern shell written in Rust";
-    homepage = "https://www.nushell.sh/";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      johntitor
-      joaquintrinanes
-      ryan4yin
-    ];
-    mainProgram = "nu";
-  };
-}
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
index 7d3d396b73cc..dbc98bdf827b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9377,12 +9377,24 @@ with pkgs;
       inherit modules;
     };
 
-  nushell = callPackage ../shells/nushell { };
-
-  nushellPlugins = recurseIntoAttrs (
-    callPackage ../shells/nushell/plugins {
-    }
-  );
+  nushellPlugins = recurseIntoAttrs {
+    gstat = callPackage ../by-name/nu/nushell-plugin-gstat/package.nix { };
+    formats = callPackage ../by-name/nu/nushell-plugin-formats/package.nix { };
+    polars = callPackage ../by-name/nu/nushell-plugin-polars/package.nix { };
+    query = callPackage ../by-name/nu/nushell-plugin-query/package.nix { };
+    net = callPackage ../by-name/nu/nushell-plugin-net/package.nix { };
+    units = callPackage ../by-name/nu/nushell-plugin-units/package.nix { };
+    highlight = callPackage ../by-name/nu/nushell-plugin-highlight/package.nix { };
+    dbus = callPackage ../by-name/nu/nushell-plugin-dbus/package.nix {
+      inherit dbus;
+    };
+    skim = callPackage ../by-name/nu/nushell-plugin-skim/package.nix { };
+    semver = callPackage ../by-name/nu/nushell-plugin-semver/package.nix { };
+    hcl = callPackage ../by-name/nu/nushell-plugin-hcl/package.nix { };
+    desktop_notifications =
+      callPackage ../by-name/nu/nushell-plugin-desktop_notifications/package.nix
+        { };
+  };
 
   net-tools =
     # some platforms refer back to this from unixtools, so this is needed to
