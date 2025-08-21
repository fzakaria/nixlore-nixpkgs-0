From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/40] yices: move to by-name
Date: Thu, 21 Aug 2025 16:51:38 +0000
Message-ID: <435614.patch.b738a8a90bb5@nixpkgs.nixlore.dev>
In-Reply-To: <435614@nixpkgs.nixlore.dev>
References: <435614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435614/commits/b738a8a90bb5a99cba58f09fb187f56f8ffec92c
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/logic/yices/default.nix           | 48 -----------------
 pkgs/by-name/yi/yices/package.nix             | 51 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 --
 3 files changed, 51 insertions(+), 52 deletions(-)
 delete mode 100644 pkgs/applications/science/logic/yices/default.nix
 create mode 100644 pkgs/by-name/yi/yices/package.nix

diff --git a/pkgs/applications/science/logic/yices/default.nix b/pkgs/applications/science/logic/yices/default.nix
deleted file mode 100644
index 937643c4abde..000000000000
--- a/pkgs/applications/science/logic/yices/default.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cudd,
-  gmp-static,
-  gperf,
-  autoreconfHook,
-  libpoly,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "yices";
-  version = "2.6.5";
-
-  src = fetchFromGitHub {
-    owner = "SRI-CSL";
-    repo = "yices2";
-    rev = "Yices-${version}";
-    hash = "sha256-/sKyHkFW5I5kojNIRPEKojzTvfRZiyVIN5VlBIbAV7k=";
-  };
-
-  postPatch = "patchShebangs tests/regress/check.sh";
-
-  nativeBuildInputs = [ autoreconfHook ];
-  buildInputs = [
-    cudd
-    gmp-static
-    gperf
-    libpoly
-  ];
-  configureFlags = [
-    "--with-static-gmp=${gmp-static.out}/lib/libgmp.a"
-    "--with-static-gmp-include-dir=${gmp-static.dev}/include"
-    "--enable-mcsat"
-  ];
-
-  enableParallelBuilding = true;
-  doCheck = true;
-
-  meta = with lib; {
-    description = "High-performance theorem prover and SMT solver";
-    homepage = "https://yices.csl.sri.com";
-    license = licenses.gpl3;
-    platforms = with platforms; linux ++ darwin;
-    maintainers = with maintainers; [ thoughtpolice ];
-  };
-}
diff --git a/pkgs/by-name/yi/yices/package.nix b/pkgs/by-name/yi/yices/package.nix
new file mode 100644
index 000000000000..d47da8915619
--- /dev/null
+++ b/pkgs/by-name/yi/yices/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cudd,
+  gmp,
+  gperf,
+  autoreconfHook,
+  libpoly,
+}:
+
+let
+  gmp-static = gmp.override { withStatic = true; };
+in
+stdenv.mkDerivation rec {
+  pname = "yices";
+  version = "2.6.5";
+
+  src = fetchFromGitHub {
+    owner = "SRI-CSL";
+    repo = "yices2";
+    rev = "Yices-${version}";
+    hash = "sha256-/sKyHkFW5I5kojNIRPEKojzTvfRZiyVIN5VlBIbAV7k=";
+  };
+
+  postPatch = "patchShebangs tests/regress/check.sh";
+
+  nativeBuildInputs = [ autoreconfHook ];
+  buildInputs = [
+    cudd
+    gmp-static
+    gperf
+    libpoly
+  ];
+  configureFlags = [
+    "--with-static-gmp=${gmp-static.out}/lib/libgmp.a"
+    "--with-static-gmp-include-dir=${gmp-static.dev}/include"
+    "--enable-mcsat"
+  ];
+
+  enableParallelBuilding = true;
+  doCheck = true;
+
+  meta = with lib; {
+    description = "High-performance theorem prover and SMT solver";
+    homepage = "https://yices.csl.sri.com";
+    license = licenses.gpl3;
+    platforms = with platforms; linux ++ darwin;
+    maintainers = with maintainers; [ thoughtpolice ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 219c66990f05..f617a48a2f10 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15105,10 +15105,6 @@ with pkgs;
 
   why3 = callPackage ../applications/science/logic/why3 { coqPackages = coqPackages_8_20; };
 
-  yices = callPackage ../applications/science/logic/yices {
-    gmp-static = gmp.override { withStatic = true; };
-  };
-
   tlaps = callPackage ../applications/science/logic/tlaplus/tlaps.nix {
     inherit (ocaml-ng.ocamlPackages_4_14_unsafe_string) ocaml;
   };
