From: "sheepforce" <phillip.seeber@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] ddx: init at 1.0.2
Date: Mon, 09 Nov 2026 15:33:56 +0000
Message-ID: <585531.patch.f10798834757@nixpkgs.nixlore.dev>
In-Reply-To: <585531@nixpkgs.nixlore.dev>
References: <585531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585531/commits/f10798834757c168ddad70f229020f062de10da5
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: GLM-5.2 in Kilo-Code 7.8.8
---
 pkgs/by-name/dd/ddx/package.nix | 66 +++++++++++++++++++++++++++++++++
 1 file changed, 66 insertions(+)
 create mode 100644 pkgs/by-name/dd/ddx/package.nix

diff --git a/pkgs/by-name/dd/ddx/package.nix b/pkgs/by-name/dd/ddx/package.nix
new file mode 100644
index 000000000000..9d1b4bc76bc4
--- /dev/null
+++ b/pkgs/by-name/dd/ddx/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  gfortran,
+  meson,
+  ninja,
+  pkg-config,
+  blas,
+  lapack,
+  python3,
+}:
+
+assert !(blas.isILP64);
+assert !(lapack.isILP64);
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ddx";
+  version = "1.0.2";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "ddsolvation";
+    repo = "ddX";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-JPqeDtHhN7bBHbSZ9UFnoBNm+RvmaWptzXBeDvifFl4=";
+  };
+
+  postPatch = ''
+    patchShebangs --build config/install-mod.py
+  '';
+
+  nativeBuildInputs = [
+    gfortran
+    meson
+    ninja
+    pkg-config
+    python3
+  ];
+
+  buildInputs = [
+    blas
+    lapack
+  ];
+
+  mesonFlags = [
+    "-Dtests=false"
+  ];
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  doCheck = false;
+
+  meta = {
+    description = "Fast continuum solvation based on domain decomposition";
+    mainProgram = "ddX_exec";
+    license = lib.licenses.lgpl3Plus;
+    homepage = "https://github.com/ddsolvation/ddX";
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.sheepforce ];
+  };
+})
