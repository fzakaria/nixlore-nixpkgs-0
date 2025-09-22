From: =?utf-8?q?Dennis_Vestergaard_V=C3=A6rum?= <github@varum.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustnet: init at 1.2.0
Date: Mon, 22 Sep 2025 17:50:24 +0000
Message-ID: <445289.patch.44ad1666bc1e@nixpkgs.nixlore.dev>
In-Reply-To: <445289@nixpkgs.nixlore.dev>
References: <445289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445289/commits/44ad1666bc1e8f68676f9a1ecc5c65c7181c4844
X-GitHub-Login: dvaerum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rustnet/package.nix | 70 +++++++++++++++++++++++++++++
 1 file changed, 70 insertions(+)
 create mode 100644 pkgs/by-name/ru/rustnet/package.nix

diff --git a/pkgs/by-name/ru/rustnet/package.nix b/pkgs/by-name/ru/rustnet/package.nix
new file mode 100644
index 000000000000..9b687f956ae2
--- /dev/null
+++ b/pkgs/by-name/ru/rustnet/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+  pkg-config,
+  versionCheckHook,
+  elfutils,
+  zlib,
+  libbpf,
+  libpcap,
+  clangStdenv,
+}:
+let
+  pname = "rustnet";
+  version = "1.2.0";
+in
+rustPlatform.buildRustPackage.override { stdenv = clangStdenv; } {
+  inherit pname version;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "domcyrus";
+    repo = "rustnet";
+    tag = "v${version}";
+    hash = "sha256-ZTCcPTKlKnUNlD4Ayf5dV7Yi2BuKwJ/0IwO3YqlB6u8=";
+  };
+
+  cargoHash = "sha256-5Zgo6Ypyrhy5IHC1IiWxgP4aOOdyBNEBBHWi0rsDji0=";
+
+  nativeBuildInputs = [
+    pkg-config
+    versionCheckHook
+  ];
+
+  buildInputs = [
+    elfutils
+    libbpf
+    libpcap
+    zlib
+  ];
+
+  # Required for libbpf-sys to build correctly
+  hardeningDisable = [
+    "zerocallusedregs"
+  ];
+
+  # Set environment variables for libbpf-sys
+  env = {
+    LIBBPF_SYS_LIBRARY_PATH = "${libbpf}/lib";
+    LIBBPF_SYS_INCLUDE_PATH = "${libbpf}/include";
+  };
+
+  checkFlags = [
+    "--skip=network::platform::linux::interface_stats::tests::test_get_all_stats"
+    "--skip=network::platform::linux::interface_stats::tests::test_list_interfaces"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "High-performance, cross-platform network monitoring terminal UI tool built with Rust";
+    homepage = "https://github.com/domcyrus/rustnet";
+    changelog = "https://github.com/domcyrus/rustnet/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ dvaerum ];
+    mainProgram = "rustnet";
+    platforms = lib.platforms.linux;
+  };
+}
