From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ncro: init at 2.4.0
Date: Thu, 18 Jun 2026 16:48:35 +0000
Message-ID: <533027.patch.bb8b5148f12c@nixpkgs.nixlore.dev>
In-Reply-To: <533027@nixpkgs.nixlore.dev>
References: <533027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533027/commits/bb8b5148f12ca6a6b0eac0dcefd318965949dfef
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sighery <11218602+Sighery@users.noreply.github.com>
Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
Signed-off-by: faukah <fau@faukah.com>
Change-Id: Ic1f97b4e358a773b38a5ff78d444e8176a6a6964
---
 pkgs/by-name/nc/ncro/package.nix | 78 ++++++++++++++++++++++++++++++++
 1 file changed, 78 insertions(+)
 create mode 100644 pkgs/by-name/nc/ncro/package.nix

diff --git a/pkgs/by-name/nc/ncro/package.nix b/pkgs/by-name/nc/ncro/package.nix
new file mode 100644
index 000000000000..a858ce839b6d
--- /dev/null
+++ b/pkgs/by-name/nc/ncro/package.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  openssl,
+  cacert,
+  sqlite,
+  wild ? null,
+  clang,
+  nix-update-script,
+  versionCheckHook,
+}:
+let
+  hasWild =
+    stdenv.hostPlatform.isLinux && (stdenv.hostPlatform.isx86_64 || stdenv.hostPlatform.isAarch64);
+in
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "ncro";
+  version = "2.4.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "manic-systems";
+    repo = "ncro";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-xuMwlDKryFsd+wYA1sQSJZWoU4f+c3/tqs2rb8sSfXg=";
+  };
+
+  cargoHash = "sha256-twPCq6VEAWezccoP4c/UqIgIgseXwQa60zxHsZE4fbU=";
+
+  useNextest = true;
+
+  nativeBuildInputs = [
+    pkg-config
+    cacert
+  ]
+  ++ lib.optionals hasWild [
+    wild
+    clang
+  ];
+
+  buildInputs = [
+    openssl
+    sqlite
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  env = {
+    # reqwest (rustls) needs a CA bundle to construct a TLS client, even in
+    # tests that never make network requests.
+    SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
+  }
+  // lib.optionalAttrs hasWild {
+    RUSTFLAGS = "-Clinker=${clang}/bin/clang -Clink-arg=--ld-path=wild";
+  };
+
+  meta = {
+    homepage = "https://github.com/manic-systems/ncro";
+    description = "Lightweight HTTP proxy, optimized for Nix binary cache routing";
+    changelog = "https://github.com/manic-systems/ncro/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.eupl12;
+    maintainers = with lib.maintainers; [
+      amaanq
+      atagen
+      faukah
+      max
+      NotAShelf
+    ];
+    mainProgram = "ncro";
+  };
+})
