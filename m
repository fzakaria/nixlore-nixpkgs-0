From: "Phillip Seeber" <phillip.seeber@uni-jena.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/17] greenx: initi at 2.2
Date: Mon, 28 Jul 2025 14:35:16 +0000
Message-ID: <429106.patch.d6426fb7ea83@nixpkgs.nixlore.dev>
In-Reply-To: <429106@nixpkgs.nixlore.dev>
References: <429106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429106/commits/d6426fb7ea83fd538dee3aed4b74eb6fc7fd2d60
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/greenx/package.nix | 48 ++++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/gr/greenx/package.nix

diff --git a/pkgs/by-name/gr/greenx/package.nix b/pkgs/by-name/gr/greenx/package.nix
new file mode 100644
index 000000000000..9123d6727590
--- /dev/null
+++ b/pkgs/by-name/gr/greenx/package.nix
@@ -0,0 +1,48 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  gfortran,
+  cmake,
+  pkg-config,
+  blas,
+  lapack,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "greenx";
+  version = "2.2";
+
+  src = fetchFromGitHub {
+    owner = "nomad-coe";
+    repo = "greenx";
+    rev = "v${version}";
+    hash = "sha256-otIs2Y79KoEL4ut8YQe7Y27LpmpId8h/X8B6GIg8l+E=";
+  };
+
+  nativeBuildInputs = [
+    gfortran
+    pkg-config
+    cmake
+  ];
+
+  buildInputs = [
+    blas
+    lapack
+  ];
+
+  # Uses a hacky python setup run by cmake, which is hard to get running
+  doCheck = false;
+
+  preCheck = ''
+    export OMP_NUM_THREADS=2
+  '';
+
+  meta = with lib; {
+    description = "Library for Green’s function based electronic structure theory calculations";
+    license = [ licenses.asl20 ];
+    homepage = "https://github.com/nomad-coe/greenX";
+    platforms = platforms.linux;
+    maintainers = [ maintainers.sheepforce ];
+  };
+}
