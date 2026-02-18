From: "Andres Vargas" <avargas@intertalksystems.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] weechat-matrix-rs: init at 0-unstable-2025-10-09
Date: Wed, 18 Feb 2026 03:14:58 +0000
Message-ID: <491595.patch.e2607465548e@nixpkgs.nixlore.dev>
In-Reply-To: <491595@nixpkgs.nixlore.dev>
References: <491595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491595/commits/e2607465548ec59d83e14f9836ac6c08f90594ea
X-GitHub-Login: zodman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/weechat-matrix-rs/package.nix | 61 +++++++++++++++++++
 1 file changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/we/weechat-matrix-rs/package.nix

diff --git a/pkgs/by-name/we/weechat-matrix-rs/package.nix b/pkgs/by-name/we/weechat-matrix-rs/package.nix
new file mode 100644
index 000000000000..0baaef3fe0eb
--- /dev/null
+++ b/pkgs/by-name/we/weechat-matrix-rs/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  weechat,
+  openssl,
+  sqlite,
+  runCommand,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "weechat-matrix-rs";
+  version = "0-unstable-2025-10-09";
+  src = fetchFromGitHub {
+    owner = "poljar";
+    repo = "weechat-matrix-rs";
+    rev = "4cc5777b630ba4d6a9c964248531f283178a4717";
+    hash = "sha256-CF4xDoRYey9F8/XSW/euNb8IjZXyP6k0Nj61shsmyEo=";
+  };
+  cargoHash = "sha256-jAlBCmLJfWWAUHd3ySB930iqAVXMh6ueba7xS///Rt0=";
+  nativeBuildInputs = [
+    pkg-config
+    rustPlatform.bindgenHook
+  ];
+  buildInputs = [
+    weechat
+    openssl
+    sqlite
+  ];
+  postInstall = ''
+    mkdir -p $out/lib/weechat/plugins
+    mv $out/lib/libmatrix${stdenv.hostPlatform.extensions.sharedLibrary} $out/lib/weechat/plugins/matrix${stdenv.hostPlatform.extensions.sharedLibrary}
+  '';
+  passthru.tests.load-plugin =
+    runCommand "${finalAttrs.pname}-test-load"
+      {
+        nativeBuildInputs = [ weechat ];
+      }
+      ''
+        weechat -t -d "$(mktemp -d)" \
+         --run-command "/plugin load ${finalAttrs.finalPackage}/lib/weechat/plugins/matrix${stdenv.hostPlatform.extensions.sharedLibrary} ; /quit" \
+         2>&1 | tee log
+        if grep -q 'Plugin "matrix" loaded' log; then
+          echo "Check passed: matrix plugin loaded into WeeChat."
+          touch $out
+        else
+          echo "Check failed: 'matrix' not found in WeeChat output."
+          exit 1
+        fi
+      '';
+  meta = {
+    description = "Rust plugin for WeeChat to communicate over Matrix";
+    homepage = "https://github.com/poljar/weechat-matrix-rs";
+    license = lib.licenses.isc;
+    maintainers = with lib.maintainers; [ zodman ];
+    platforms = lib.platforms.unix;
+  };
+
+})
