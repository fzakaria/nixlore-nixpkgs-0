From: "Kai Zhao" <zhaokaijia@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sz3: init at 3.4.0
Date: Fri, 04 Dec 2026 19:06:37 +0000
Message-ID: <597610.patch.8457be149296@nixpkgs.nixlore.dev>
In-Reply-To: <597610@nixpkgs.nixlore.dev>
References: <597610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597610/commits/8457be149296f0548419c01513defc651ba00383
X-GitHub-Login: ayzk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/sz/sz3/package.nix | 67 +++++++++++++++++++++++++++++++++
 1 file changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/sz/sz3/package.nix

diff --git a/pkgs/by-name/sz/sz3/package.nix b/pkgs/by-name/sz/sz3/package.nix
new file mode 100644
index 000000000000..8609f8f04b23
--- /dev/null
+++ b/pkgs/by-name/sz/sz3/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  zstd,
+  hdf5,
+  llvmPackages,
+  versionCheckHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "sz3";
+  version = "3.4.0";
+
+  src = fetchFromGitHub {
+    owner = "szcompressor";
+    repo = "SZ3";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-GTSVpVU8fvFwHlWYOX4EIxdTqObuEqnaf8qMdONjltA=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [
+    zstd
+    hdf5
+  ]
+  ++ lib.optionals stdenv.cc.isClang [ llvmPackages.openmp ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_SHARED_LIBS" true)
+    (lib.cmakeBool "SZ3_USE_BUNDLED_ZSTD" false)
+    (lib.cmakeBool "BUILD_H5Z_FILTER" true)
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "-v";
+
+  # Round trip the sample file shipped in the source and check the error bound.
+  postInstallCheck = ''
+    $out/bin/sz3_smoke_test | grep "Smoke test passed"
+    $out/bin/sz3 -f -i ../tools/sz3/testfloat_8_8_128.dat -z test.sz -o test.out \
+      -3 8 8 128 -M ABS 1e-3 -a | tee sz3.log
+    awk '/^Max absolute error = / { found = 1; ok = ($5 <= 1e-3) } END { exit !(found && ok) }' sz3.log
+  '';
+
+  meta = {
+    description = "Modular error-bounded lossy compression framework for scientific data";
+    homepage = "https://github.com/szcompressor/SZ3";
+    changelog = "https://github.com/szcompressor/SZ3/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mkLicense {
+      shortName = "sz3";
+      fullName = "SZ3 BSD-style license (UChicago Argonne, SF-16-105)";
+      url = "https://github.com/szcompressor/SZ3/blob/v${finalAttrs.version}/copyright-and-BSD-license.txt";
+      free = true;
+      redistributable = true;
+    };
+    maintainers = with lib.maintainers; [ ayzk ];
+    mainProgram = "sz3";
+    platforms = lib.platforms.unix;
+  };
+})
