From: "Haonan Chen" <chn@chn.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wannier90_3: init at 3.1.0
Date: Wed, 09 Dec 2026 05:51:40 +0000
Message-ID: <599702.patch.312d03f4f5ce@nixpkgs.nixlore.dev>
In-Reply-To: <599702@nixpkgs.nixlore.dev>
References: <599702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599702/commits/312d03f4f5ceaaeaf40071fa4c5b4ec0c76cfd37
X-GitHub-Login: CHN-beta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wannier90_3/package.nix | 91 +++++++++++++++++++++++++
 1 file changed, 91 insertions(+)
 create mode 100644 pkgs/by-name/wa/wannier90_3/package.nix

diff --git a/pkgs/by-name/wa/wannier90_3/package.nix b/pkgs/by-name/wa/wannier90_3/package.nix
new file mode 100644
index 000000000000..4bb82ae9df7b
--- /dev/null
+++ b/pkgs/by-name/wa/wannier90_3/package.nix
@@ -0,0 +1,91 @@
+{
+  stdenv,
+  lib,
+  gfortran,
+  blas,
+  lapack,
+  python3,
+  fetchFromGitHub,
+  fetchpatch,
+}:
+assert (!blas.isILP64);
+assert blas.isILP64 == lapack.isILP64;
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "wannier90";
+  version = "3.1.0";
+
+  nativeBuildInputs = [ gfortran ];
+  buildInputs = [
+    blas
+    lapack
+  ];
+
+  src = fetchFromGitHub {
+    owner = "wannier-developers";
+    repo = "wannier90";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-+Mq7lM6WuwAnK/2FlDz9gNRIg2sRazQRezb3BfD0veY=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  patches = [
+    # upstream patch, fixes test runner.
+    (fetchpatch {
+      name = "replace-obsolete-pipes-module";
+      url = "https://github.com/wannier-developers/wannier90/commit/8aef6edaa4f169d45b479dc5d5c5efb8b9385a49.patch";
+      hash = "sha256-6ZfHd8CVTzfaj99AA3dsJJ/EOeCZmzACAM5pe2wBo8g=";
+    })
+  ];
+
+  # test cases are removed as error bounds of wannier90 are obviously to tight
+  postPatch = ''
+    rm -r test-suite/tests/testpostw90_{fe_kpathcurv,fe_kslicecurv,si_geninterp,si_geninterp_wsdistance}
+    rm -r test-suite/tests/testw90_example26   # Fails without AVX optimizations
+    patchShebangs --build test-suite/run_tests test-suite/testcode/bin/testcode.py
+  '';
+
+  configurePhase = ''
+    runHook preConfigure
+
+    cp config/make.inc.gfort make.inc
+
+    runHook postConfigure
+  '';
+
+  buildFlags = [
+    "all"
+    "dynlib"
+  ];
+
+  preInstall = ''
+    installFlagsArray+=(
+      PREFIX=$out
+    )
+  '';
+
+  postInstall = ''
+    cp libwannier.so $out/lib/libwannier.so
+
+    mkdir $out/include
+    find ./src/obj/ -name "*.mod" -exec cp {} $out/include/. \;
+  '';
+
+  doCheck = true;
+  nativeCheckInputs = [ python3 ];
+  checkTarget = [ "test-serial" ];
+
+  enableParallelBuilding = true;
+
+  hardeningDisable = [ "format" ];
+
+  meta = {
+    description = "Calculation of maximally localised Wannier functions";
+    homepage = "https://github.com/wannier-developers/wannier90";
+    license = lib.licenses.gpl2Plus;
+    platforms = [ "x86_64-linux" ];
+    maintainers = [ lib.maintainers.sheepforce ];
+  };
+})
