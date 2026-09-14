From: "Tsiry Sandratraina" <tsiry.sndr@rocksky.app>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] music-player: init at 0.4.2
Date: Mon, 14 Sep 2026 20:01:28 +0000
Message-ID: <563316.patch.e69d8220979e@nixpkgs.nixlore.dev>
In-Reply-To: <563316@nixpkgs.nixlore.dev>
References: <563316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563316/commits/e69d8220979ed2eb0017471b5e23598871a82b54
X-GitHub-Login: tsirysndr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/music-player/package.nix | 59 ++++++++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/mu/music-player/package.nix

diff --git a/pkgs/by-name/mu/music-player/package.nix b/pkgs/by-name/mu/music-player/package.nix
new file mode 100644
index 000000000000..719c671412c3
--- /dev/null
+++ b/pkgs/by-name/mu/music-player/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  protobuf,
+  openssl,
+  zstd,
+  alsa-lib,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "music-player";
+  version = "0.4.2";
+
+  src = fetchFromGitHub {
+    owner = "tsirysndr";
+    repo = "music-player";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ZcLDw9+bH3Iu3zdIyFdlIeAQfsnySDnfeJoHr2yViuA=";
+  };
+
+  cargoHash = "sha256-W5VWyXDleZYm+w0yDRTHfRuZjvA2gsXn1eE0UQYg77A=";
+
+  cargoBuildFlags = [
+    "--package"
+    "music-player"
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+    protobuf
+  ];
+
+  buildInputs = [
+    openssl
+    zstd
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    alsa-lib
+  ];
+
+  env.ZSTD_SYS_USE_PKG_CONFIG = true;
+
+  doCheck = false;
+
+  meta = {
+    description = "Extensible music player daemon written in Rust";
+    homepage = "https://github.com/tsirysndr/music-player";
+    changelog = "https://github.com/tsirysndr/music-player/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ tsirysndr ];
+    mainProgram = "music-player";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
