From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plink2: init at 2.0.0-a.7.6
Date: Wed, 16 Sep 2026 15:04:17 +0000
Message-ID: <563938.patch.68982e789767@nixpkgs.nixlore.dev>
In-Reply-To: <563938@nixpkgs.nixlore.dev>
References: <563938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563938/commits/68982e78976732a22df02d302aa18447acd8335b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plink2/package.nix | 78 ++++++++++++++++++++++++++++++
 1 file changed, 78 insertions(+)
 create mode 100644 pkgs/by-name/pl/plink2/package.nix

diff --git a/pkgs/by-name/pl/plink2/package.nix b/pkgs/by-name/pl/plink2/package.nix
new file mode 100644
index 000000000000..50793e170be8
--- /dev/null
+++ b/pkgs/by-name/pl/plink2/package.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  blas,
+  lapack,
+  zlib,
+  zstd,
+  versionCheckHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "plink2";
+  version = "2.0.0-a.7.6";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "chrchang";
+    repo = "plink-ng";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-IxyoC8oHZN7JLoOJGKI8F61JX0C0OwpbmQ8rJQQ38wU=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/2.0/build_dynamic";
+
+  buildInputs = [
+    zlib
+    zstd
+  ]
+  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
+    blas
+    lapack
+  ];
+
+  makeFlags = [
+    "CC=${stdenv.cc.targetPrefix}cc"
+    "CXX=${stdenv.cc.targetPrefix}c++"
+    # Use the zstd from nixpkgs instead of the vendored copy.
+    "STATIC_ZSTD="
+    # Without this, the makefile appends a literal `""` to the target names.
+    "SFX="
+  ]
+  # On Darwin, the makefile defaults to the Accelerate framework.
+  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
+    "BLASFLAGS=-llapacke -llapack -lcblas -lblas"
+  ];
+
+  buildFlags = [ "plink2" ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 plink2 -t $out/bin
+
+    runHook postInstall
+  '';
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
+  meta = {
+    description = "Whole genome association analysis toolset";
+    homepage = "https://www.cog-genomics.org/plink/2.0/";
+    downloadPage = "https://github.com/chrchang/plink-ng";
+    changelog = "https://github.com/chrchang/plink-ng/releases/tag/${finalAttrs.src.tag}";
+    license = with lib.licenses; [
+      gpl3Plus
+      lgpl3Plus
+    ];
+    mainProgram = "plink2";
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+    platforms = lib.platforms.unix;
+  };
+})
