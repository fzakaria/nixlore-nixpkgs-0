From: "Phillip Seeber" <phillip.seeber@uni-jena.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/17] jonquil: init at 0.3.0
Date: Mon, 28 Jul 2025 14:35:06 +0000
Message-ID: <429106.patch.13f7c95c4290@nixpkgs.nixlore.dev>
In-Reply-To: <429106@nixpkgs.nixlore.dev>
References: <429106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429106/commits/13f7c95c42905f9edb8d66486363873035240ff3
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jo/jonquil/cmake.patch | 13 ++++++
 pkgs/by-name/jo/jonquil/package.nix | 71 +++++++++++++++++++++++++++++
 2 files changed, 84 insertions(+)
 create mode 100644 pkgs/by-name/jo/jonquil/cmake.patch
 create mode 100644 pkgs/by-name/jo/jonquil/package.nix

diff --git a/pkgs/by-name/jo/jonquil/cmake.patch b/pkgs/by-name/jo/jonquil/cmake.patch
new file mode 100644
index 000000000000..b622a171d479
--- /dev/null
+++ b/pkgs/by-name/jo/jonquil/cmake.patch
@@ -0,0 +1,13 @@
+diff --git a/config/template.pc b/config/template.pc
+index b2d3c73..00eb732 100644
+--- a/config/template.pc
++++ b/config/template.pc
+@@ -1,6 +1,6 @@
+ prefix=@CMAKE_INSTALL_PREFIX@
+-libdir=${prefix}/@CMAKE_INSTALL_LIBDIR@
+-includedir=${prefix}/@CMAKE_INSTALL_INCLUDEDIR@
++libdir=/@CMAKE_INSTALL_FULL_LIBDIR@
++includedir=@CMAKE_INSTALL_FULL_INCLUDEDIR@
+ 
+ Name: @PROJECT_NAME@
+ Description: @PROJECT_DESCRIPTION@
diff --git a/pkgs/by-name/jo/jonquil/package.nix b/pkgs/by-name/jo/jonquil/package.nix
new file mode 100644
index 000000000000..6a117cb74fba
--- /dev/null
+++ b/pkgs/by-name/jo/jonquil/package.nix
@@ -0,0 +1,71 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  gfortran,
+  buildType ? "meson",
+  meson,
+  ninja,
+  cmake,
+  pkg-config,
+  test-drive,
+  toml-f,
+}:
+
+assert (
+  builtins.elem buildType [
+    "meson"
+    "cmake"
+  ]
+);
+
+stdenv.mkDerivation rec {
+  pname = "jonquil";
+  version = "0.3.0";
+
+  src = fetchFromGitHub {
+    owner = "toml-f";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-2JCTHA0nyA7xE0IA+LNrEAulHU2eIbNRvFGQ7YSQMRE=";
+  };
+
+  patches = [
+    # Fix wrong generation of package config include paths
+    ./cmake.patch
+  ];
+
+  nativeBuildInputs = [
+    gfortran
+    pkg-config
+  ]
+  ++ lib.optionals (buildType == "meson") [
+    meson
+    ninja
+  ]
+  ++ lib.optional (buildType == "cmake") cmake;
+
+  buildInputs = [
+    test-drive
+  ];
+
+  propagatedBuildInputs = [
+    toml-f
+  ];
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  meta = with lib; {
+    description = "JSON parser on top of TOML implementation";
+    license = with licenses; [
+      asl20
+      mit
+    ];
+    homepage = "https://github.com/toml-f/jonquil";
+    platforms = platforms.linux;
+    maintainers = [ maintainers.sheepforce ];
+  };
+}
