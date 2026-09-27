From: "oluceps" <secinia@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] juicity-rs: init at 1.0.3
Date: Sun, 27 Sep 2026 13:08:34 +0000
Message-ID: <567485.patch.f840a54a1686@nixpkgs.nixlore.dev>
In-Reply-To: <567485@nixpkgs.nixlore.dev>
References: <567485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567485/commits/f840a54a16862c4b0bd7df946b35f1f8d45bf778
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ju/juicity-rs/disable-ksni-tokio.patch    |  58 ++++++++++
 pkgs/by-name/ju/juicity-rs/package.nix        | 105 ++++++++++++++++++
 2 files changed, 163 insertions(+)
 create mode 100644 pkgs/by-name/ju/juicity-rs/disable-ksni-tokio.patch
 create mode 100644 pkgs/by-name/ju/juicity-rs/package.nix

diff --git a/pkgs/by-name/ju/juicity-rs/disable-ksni-tokio.patch b/pkgs/by-name/ju/juicity-rs/disable-ksni-tokio.patch
new file mode 100644
index 000000000000..b2ce61bb6468
--- /dev/null
+++ b/pkgs/by-name/ju/juicity-rs/disable-ksni-tokio.patch
@@ -0,0 +1,58 @@
+diff --git a/Cargo.lock b/Cargo.lock
+index 6c47ed2..69bfbad 100644
+--- a/Cargo.lock
++++ b/Cargo.lock
+@@ -4019,10 +4019,15 @@ version = "0.3.6"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "814b44c24cd2cb236c3b8a41c7f08237b452a8e76ecaa81f1cec40b5b678215b"
+ dependencies = [
++ "async-executor",
++ "async-io",
++ "async-lock",
++ "futures-channel",
++ "futures-lite 2.6.1",
+  "futures-util",
+  "pastey 0.2.3",
+  "serde",
+- "tokio",
++ "task-local",
+  "zbus",
+ ]
+ 
+@@ -7207,6 +7212,15 @@ version = "0.12.16"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "61c41af27dd6d1e27b1b16b489db798443478cef1f06a660c96db617ba5de3b1"
+ 
++[[package]]
++name = "task-local"
++version = "0.1.1"
++source = "registry+https://github.com/rust-lang/crates.io-index"
++checksum = "2972044a9e5e448a506a7ff6f0d03b566d8ef4cd6918a58fc59835a0f8666626"
++dependencies = [
++ "pin-project-lite",
++]
++
+ [[package]]
+ name = "tempfile"
+ version = "3.27.0"
+@@ -9178,7 +9192,6 @@ dependencies = [
+  "rustix 1.1.4",
+  "serde",
+  "serde_repr",
+- "tokio",
+  "tracing",
+  "uds_windows",
+  "uuid",
+diff --git a/gui/Cargo.toml b/gui/Cargo.toml
+index d9d87ef..1586785 100644
+--- a/gui/Cargo.toml
++++ b/gui/Cargo.toml
+@@ -23,7 +23,7 @@ rust-i18n = "3"
+ sys-locale = "0.3"
+ 
+ [target.'cfg(target_os = "linux")'.dependencies]
+-ksni = "0.3"
++ksni = { version = "0.3", default-features = false, features = ["async-io"] }
+ 
+ [target.'cfg(any(target_os = "windows", target_os = "macos"))'.dependencies]
+ tray-icon = "0.24"
diff --git a/pkgs/by-name/ju/juicity-rs/package.nix b/pkgs/by-name/ju/juicity-rs/package.nix
new file mode 100644
index 000000000000..15d7ff6fd68b
--- /dev/null
+++ b/pkgs/by-name/ju/juicity-rs/package.nix
@@ -0,0 +1,105 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  cmake,
+  pkg-config,
+  libxcb,
+  libxkbcommon,
+  fontconfig,
+  wayland,
+  makeWrapper,
+  libGL,
+  vulkan-loader,
+  testers,
+  juicity-rs,
+  withGui ? false,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "juicity-rs";
+  version = "1.0.3";
+
+  src = fetchFromGitHub {
+    owner = "juicity";
+    repo = "juicity-rs";
+    tag = "v${version}";
+    hash = "sha256-cN/AgMcI2yTAfNM8u9K4nDyEZX1l283m7Na/bF1MJyI=";
+  };
+
+  cargoHash = "sha256-nJsCtUozOppNVdlGcXbwh6s9MKxHAofeDzYZ0j5ptzM=";
+
+  nativeBuildInputs = [
+    cmake
+  ]
+  ++ lib.optionals withGui [
+    pkg-config
+    makeWrapper
+  ];
+
+  buildInputs = lib.optionals withGui [
+    libxcb
+    libxkbcommon
+    fontconfig
+    wayland
+  ];
+
+  cargoBuildFlags = [
+    "--package"
+    "juicity-client"
+    "--package"
+    "juicity-server"
+  ]
+  ++ lib.optionals withGui [
+    "--package"
+    "juicity-gui"
+  ];
+
+  cargoTestFlags = [
+    "--package"
+    "juicity-client"
+    "--package"
+    "juicity-server"
+  ]
+  ++ lib.optionals withGui [
+    "--package"
+    "juicity-gui"
+  ];
+
+  # See https://github.com/juicity/juicity-rs/pull/10
+  patches = [
+    ./disable-ksni-tokio.patch
+  ];
+
+  postFixup = lib.optionalString withGui ''
+    wrapProgram $out/bin/juicity-gui \
+      --prefix LD_LIBRARY_PATH : ${
+        lib.makeLibraryPath [
+          wayland
+          libxkbcommon
+          libxcb
+          fontconfig
+          libGL
+          vulkan-loader
+        ]
+      }
+  '';
+
+  passthru.tests = {
+    version = testers.testVersion {
+      package = juicity-rs;
+      command = "juicity-server -v";
+      version = "v${version}";
+    };
+  };
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "A QUIC-based proxy tool (Rust rewrite of juicity)";
+    homepage = "https://github.com/juicity/juicity-rs";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ oluceps ];
+    mainProgram = if withGui then "juicity-gui" else "juicity-server";
+  };
+}
