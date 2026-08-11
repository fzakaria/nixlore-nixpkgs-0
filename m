From: "ekzyis" <ramdip.singhgill@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mostrix: init at 0.2.3
Date: Tue, 11 Aug 2026 23:12:50 +0000
Message-ID: <551662.patch.a2c93fcda392@nixpkgs.nixlore.dev>
In-Reply-To: <551662@nixpkgs.nixlore.dev>
References: <551662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551662/commits/a2c93fcda3925c7b0c164746efa0c7eb2d693fd4
X-GitHub-Login: ekzyis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mostrix/log-to-home-dir.patch | 28 +++++++
 pkgs/by-name/mo/mostrix/package.nix           | 76 +++++++++++++++++++
 2 files changed, 104 insertions(+)
 create mode 100644 pkgs/by-name/mo/mostrix/log-to-home-dir.patch
 create mode 100644 pkgs/by-name/mo/mostrix/package.nix

diff --git a/pkgs/by-name/mo/mostrix/log-to-home-dir.patch b/pkgs/by-name/mo/mostrix/log-to-home-dir.patch
new file mode 100644
index 000000000000..f98a0b6a32e2
--- /dev/null
+++ b/pkgs/by-name/mo/mostrix/log-to-home-dir.patch
@@ -0,0 +1,28 @@
+diff --git a/src/main.rs b/src/main.rs
+index ead056d..4e1b46d 100644
+--- a/src/main.rs
++++ b/src/main.rs
+@@ -149,6 +149,14 @@ fn setup_logger(level: &str) -> Result<(), fern::InitError> {
+         "error" => log::LevelFilter::Error,
+         _ => log::LevelFilter::Info, // Default to Info for invalid values
+     };
++    let log_path = match dirs::home_dir() {
++        Some(home) => {
++            let app_dir = home.join(format!(".{}", env!("CARGO_PKG_NAME")));
++            std::fs::create_dir_all(&app_dir)?;
++            app_dir.join("app.log")
++        }
++        None => std::path::PathBuf::from("app.log"),
++    };
+     Dispatch::new()
+         .format(|out, message, record| {
+             out.finish(format_args!(
+@@ -159,7 +167,7 @@ fn setup_logger(level: &str) -> Result<(), fern::InitError> {
+             ))
+         })
+         .level(log_level)
+-        .chain(fern::log_file("app.log")?) // Guarda en logs/app.log
++        .chain(fern::log_file(&log_path)?)
+         .apply()?;
+     Ok(())
+ }
diff --git a/pkgs/by-name/mo/mostrix/package.nix b/pkgs/by-name/mo/mostrix/package.nix
new file mode 100644
index 000000000000..7f4a720d7127
--- /dev/null
+++ b/pkgs/by-name/mo/mostrix/package.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  cmake,
+  perl,
+  makeWrapper,
+  stdenv,
+  wayland,
+  libxkbcommon,
+  libxcb,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "mostrix";
+  version = "0.2.3";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "MostroP2P";
+    repo = "mostrix";
+    tag = "v${version}";
+    hash = "sha256-zKzPP+GRVLAon1ULDWOhcDjM/E4VAIsmnDethCoyL/w=";
+  };
+
+  cargoHash = "sha256-9mcSTB4guSrniQH0N9B+0//lpjLRoUWbaw22NZ9ps2U=";
+
+  patches = [
+    # write app.log to ~/.mostrix instead of read-only nix store
+    ./log-to-home-dir.patch
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+    # aws-lc-sys (pulled in transitively via rustls/nostr-sdk) builds its
+    # vendored C sources with cmake, and uses perl for the asm generators.
+    cmake
+    perl
+    makeWrapper
+  ];
+
+  # sqlite (via libsqlite3-sys "bundled") is compiled from vendored C sources,
+  # so no system sqlite is required at build time.
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    wayland
+    libxkbcommon
+    libxcb
+  ];
+
+  # Some tests initialize the SQLite database under $HOME/.mostrix, which is
+  # unwritable in the build sandbox.
+  preCheck = ''
+    export HOME=$(mktemp -d)
+  '';
+
+  # TODO: add versionCheckHook once upstream has a --version flag.
+
+  # arboard dlopens the Wayland/X11 clipboard backends at runtime; make the
+  # libraries discoverable so copy/paste works outside a dev shell.
+  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
+    wrapProgram $out/bin/mostrix \
+      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath buildInputs}
+  '';
+
+  meta = {
+    description = "Mostro TUI client for peer-to-peer Bitcoin trading over Nostr";
+    homepage = "https://github.com/MostroP2P/mostrix";
+    changelog = "https://github.com/MostroP2P/mostrix/blob/v${version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ekzyis ];
+    mainProgram = "mostrix";
+    platforms = lib.platforms.unix;
+  };
+}
