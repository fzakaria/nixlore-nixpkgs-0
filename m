From: "nyanloutre" <paul@nyanlout.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nginxModules.acme: init at 0.4.1
Date: Thu, 14 Aug 2025 13:50:36 +0000
Message-ID: <433676.patch.ea689012dd95@nixpkgs.nixlore.dev>
In-Reply-To: <433676@nixpkgs.nixlore.dev>
References: <433676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433676/commits/ea689012dd956190a0eaaa08e7afb6e9ce34a7cc
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../http/nginx/modules/acme/package.nix       | 65 +++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 pkgs/servers/http/nginx/modules/acme/package.nix

diff --git a/pkgs/servers/http/nginx/modules/acme/package.nix b/pkgs/servers/http/nginx/modules/acme/package.nix
new file mode 100644
index 000000000000..2d24485029cb
--- /dev/null
+++ b/pkgs/servers/http/nginx/modules/acme/package.nix
@@ -0,0 +1,65 @@
+{
+  fetchFromGitHub,
+  lib,
+  runCommand,
+  rustPlatform,
+  openssl,
+  cargo,
+  rustc,
+  pkg-config,
+  mkNginxPlugin,
+}:
+
+mkNginxPlugin (finalAttrs: rec {
+  pname = "acme";
+  version = "0.4.1";
+  src =
+    let
+      src = fetchFromGitHub {
+        name = "acme";
+        owner = "nginx";
+        repo = "nginx-acme";
+        tag = "v${finalAttrs.version}";
+        hash = "sha256-+Nvjij/2g0AM97mhYYjkbfhhuxdFS61hx+JwtV+IwIY=";
+      };
+      combined =
+        runCommand "vendored-repo"
+          {
+            nativeBuildInputs = [
+              rustPlatform.cargoSetupHook
+            ];
+            cargoDeps = rustPlatform.importCargoLock {
+              lockFile = "${src}/Cargo.lock";
+            };
+          }
+          ''
+            mkdir -p $out
+            cp -r ${src}/* $out/
+
+            runHook postUnpack
+            cp -r cargo-vendor-dir $out/
+            cp -r .cargo $out/
+          '';
+    in
+    combined;
+
+  preConfigure = ''
+    export NGX_RUSTC_OPT="--config ${src}/.cargo/config.toml"
+    export OPENSSL_NO_VENDOR=1
+  '';
+
+  buildInputs = [
+    openssl
+    cargo
+    rustPlatform.bindgenHook
+    rustc
+    pkg-config
+  ];
+
+  meta = with lib; {
+    description = "Implementation of the automatic certificate management (ACMEv2) protocol";
+    homepage = "https://github.com/nginx/nginx-acme";
+    license = with licenses; [ asl20 ];
+    maintainers = with maintainers; [ nyanloutre ];
+  };
+})
