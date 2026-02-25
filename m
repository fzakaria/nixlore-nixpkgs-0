From: =?utf-8?q?=C5=A0t=C4=9Bp=C3=A1n_Beran?= <beranstepan@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.ur-rtde: init at 1.6.0
Date: Wed, 25 Feb 2026 21:25:47 +0000
Message-ID: <494157.patch.97eb8dc08847@nixpkgs.nixlore.dev>
In-Reply-To: <494157@nixpkgs.nixlore.dev>
References: <494157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494157/commits/97eb8dc0884759991e0d6cad8e2bfe9c5a705177
X-GitHub-Login: stepisptr-t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ur-rtde/default.nix        | 69 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 71 insertions(+)
 create mode 100644 pkgs/development/python-modules/ur-rtde/default.nix

diff --git a/pkgs/development/python-modules/ur-rtde/default.nix b/pkgs/development/python-modules/ur-rtde/default.nix
new file mode 100644
index 000000000000..b72c3f4697c2
--- /dev/null
+++ b/pkgs/development/python-modules/ur-rtde/default.nix
@@ -0,0 +1,69 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitLab,
+  cmake,
+  pybind11,
+  setuptools,
+  setuptools-scm,
+  boost183,
+  ncurses,
+  pythonOlder,
+  pythonAtLeast,
+}:
+
+buildPythonPackage rec {
+  pname = "ur-rtde";
+  version = "1.6.0";
+  pyproject = true;
+
+  # newer versions fails on deprecations
+  disabled = pythonOlder "3.11" || pythonAtLeast "3.12";
+
+  src = fetchFromGitLab {
+    owner = "sdurobotics";
+    repo = "ur_rtde";
+    rev = "v${version}";
+    fetchSubmodules = true;
+    hash = "sha256-Aj/+XVlcjloNctf4lUU2Rb+Zu+GkzckqHdAZGvyIqZQ=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    pybind11
+  ];
+
+  buildInputs = [
+    # boost has to be pinned to 1.83 for compilation to succeed
+    boost183
+    ncurses
+  ];
+
+  dontUseCmakeConfigure = true;
+
+  pythonImportsCheck = [
+    "rtde_control"
+    "rtde_receive"
+    "rtde_io"
+  ];
+
+  postPatch = ''
+    # Prevent CMake from trying to download pybind11 via git during the build
+    # Use the system pybind11 instead
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "add_subdirectory(pybind11)" "find_package(pybind11 REQUIRED)" \
+      --replace-fail "FetchContent_MakeAvailable(pybind11-src)" "find_package(pybind11 REQUIRED)"
+  '';
+
+  meta = with lib; {
+    description = "A python binding for C++ library used to controll and data collection from a UR robot using the Real-Time Data Exchange (RTDE) interface";
+    homepage = "https://gitlab.com/sdurobotics/ur_rtde";
+    license = licenses.mit;
+    maintainers = with maintainers; [ stepisptr-t ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index dd19136a6ac9..8f39ec8e861a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20327,6 +20327,8 @@ self: super: with self; {
 
   uqbar = callPackage ../development/python-modules/uqbar { };
 
+  ur-rtde = callPackage ../development/python-modules/ur-rtde { };
+
   uranium = callPackage ../development/python-modules/uranium { };
 
   uri-template = callPackage ../development/python-modules/uri-template { };
