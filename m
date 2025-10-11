From: "SchweGELBin" <abramjannikmichael06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] priocpp: init at 0.0.0-unstable-2025-07-21
Date: Sat, 11 Oct 2025 19:31:17 +0000
Message-ID: <451098.patch.c9e543976052@nixpkgs.nixlore.dev>
In-Reply-To: <451098@nixpkgs.nixlore.dev>
References: <451098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451098/commits/c9e543976052fedfed7780ca1c05cbdcbf8120f4
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/priocpp/package.nix | 54 +++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/pr/priocpp/package.nix

diff --git a/pkgs/by-name/pr/priocpp/package.nix b/pkgs/by-name/pr/priocpp/package.nix
new file mode 100644
index 000000000000..d2518f9bee89
--- /dev/null
+++ b/pkgs/by-name/pr/priocpp/package.nix
@@ -0,0 +1,54 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  fmt,
+  gtest,
+  logmich,
+  tinycmmc,
+  jsoncpp,
+  sexp-cpp,
+}:
+
+stdenv.mkDerivation {
+  pname = "priocpp";
+  version = "0.0.0-unstable-2025-07-21";
+
+  src = fetchFromGitHub {
+    owner = "Grumbel";
+    repo = "priocpp";
+    rev = "b2664449adcaed93f609e3ea1fb68f8295390ce9";
+    sha256 = "sha256-tn0UNK+rQQPpSgTexOKyROOvX6ynEHFUj+gk11dlh/8=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+  propagatedBuildInputs = [
+    fmt
+    gtest
+    logmich
+    tinycmmc
+    jsoncpp
+    sexp-cpp
+  ];
+
+  cmakeFlags = [
+    "-DBUILD_EXTRA=ON"
+    "-DBUILD_TESTS=ON"
+    "-DPRIO_USE_JSONCPP=ON"
+    "-DPRIO_USE_SEXPCPP=ON"
+  ];
+
+  doCheck = true;
+
+  meta = {
+    description = "Property I/O for C++";
+    maintainers = [ lib.maintainers.SchweGELBin ];
+    platforms = lib.platforms.linux;
+    license = lib.licenses.free;
+  };
+}
