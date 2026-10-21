From: "Jerryx0709" <hujerryx77@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kaledis: init at 4.1.0
Date: Wed, 21 Oct 2026 16:31:10 +0000
Message-ID: <576913.patch.1eae5e878098@nixpkgs.nixlore.dev>
In-Reply-To: <576913@nixpkgs.nixlore.dev>
References: <576913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576913/commits/1eae5e87809830d054e32ac384f4bed211dfee3d
X-GitHub-Login: Jerryx0709
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kaledis/package.nix | 73 +++++++++++++++++++++++++++++
 1 file changed, 73 insertions(+)
 create mode 100644 pkgs/by-name/ka/kaledis/package.nix

diff --git a/pkgs/by-name/ka/kaledis/package.nix b/pkgs/by-name/ka/kaledis/package.nix
new file mode 100644
index 000000000000..8569323bd88b
--- /dev/null
+++ b/pkgs/by-name/ka/kaledis/package.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  openssl,
+  libgit2,
+  zlib,
+  stdenv,
+  makeWrapper,
+  steam-run-free,
+  zstd,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "kaledis";
+  version = "4.1.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "orpos";
+    repo = "kaledis";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-SHjjhPnmovFWem3UEvnldbP/4vhlJqruo9EwDFDiDvM=";
+  };
+
+  cargoHash = "sha256-UHUqSuI/r3Fv5Fh1l8u+9QGi73oTut9Ij/G6NGc89FA=";
+
+  # We exclude doctests as they're broken in the upstream release
+  cargoTestFlags = [
+    "--lib"
+    "--bins"
+    "--tests"
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    makeWrapper
+  ];
+
+  buildInputs = [
+    openssl
+    libgit2
+    zlib
+    zstd
+  ];
+
+  # Fix for the kaledis managed love executable
+  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+    mkdir -p "$out/libexec"
+    mv "$out/bin/kaledis" "$out/libexec/kaledis"
+
+    makeWrapper ${steam-run-free}/bin/steam-run "$out/bin/kaledis" \
+      --set APPIMAGE_EXTRACT_AND_RUN 1 \
+      --add-flags "$out/libexec/kaledis"
+  '';
+
+  meta = {
+    description = "Luau Transpiler for Love2D";
+    license = lib.licenses.mit;
+    homepage = "https://github.com/orpos/kaledis";
+    changelog = "https://github.com/orpos/kaledis/releases/tag/${finalAttrs.src.tag}";
+    mainProgram = "kaledis";
+    platforms = [
+      "x86_64-linux"
+      "x86_64-darwin"
+      "aarch64-darwin"
+    ];
+    maintainers = with lib.maintainers; [ jerryx77 ];
+  };
+})
