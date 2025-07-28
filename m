From: "Phillip Seeber" <phillip.seeber@uni-jena.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/17] openorbitaloptimizer: init at 0.1.0
Date: Mon, 28 Jul 2025 14:35:17 +0000
Message-ID: <429106.patch.289f85a12f7a@nixpkgs.nixlore.dev>
In-Reply-To: <429106@nixpkgs.nixlore.dev>
References: <429106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429106/commits/289f85a12f7a47265680af30cf4ea104d531ff61
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../op/openorbitaloptimizer/package.nix       | 51 +++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/op/openorbitaloptimizer/package.nix

diff --git a/pkgs/by-name/op/openorbitaloptimizer/package.nix b/pkgs/by-name/op/openorbitaloptimizer/package.nix
new file mode 100644
index 000000000000..a99733eb02e9
--- /dev/null
+++ b/pkgs/by-name/op/openorbitaloptimizer/package.nix
@@ -0,0 +1,51 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  gfortran,
+  cmake,
+  pkg-config,
+  armadillo,
+  blas,
+  lapack,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "OpenOrbitalOptimizer";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "susilethola";
+    repo = "openorbitaloptimizer";
+    rev = "v${version}";
+    hash = "sha256-otIs2Y79KoEL4ut8YQe7Y27LpmpId8h/X8B6GIg8l+E=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    cmake
+    gfortran
+  ];
+
+  buildInputs = [
+    armadillo
+    blas
+    lapack
+  ];
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  # Uses a hacky python setup run by cmake, which is hard to get running
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Common orbital optimisation algorithms for quantum chemistry";
+    license = [ licenses.mpl20 ];
+    homepage = "https://github.com/susilehtola/OpenOrbitalOptimizer";
+    platforms = platforms.linux;
+    maintainers = [ maintainers.sheepforce ];
+  };
+}
