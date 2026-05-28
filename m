From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/15] python3Packages.tokenspeed-triton: init at 3.7.10.post20260531
Date: Thu, 28 May 2026 08:39:44 +0000
Message-ID: <525141.patch.cd6b9f15f165@nixpkgs.nixlore.dev>
In-Reply-To: <525141@nixpkgs.nixlore.dev>
References: <525141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525141/commits/cd6b9f15f1651bcf5c4209aff5c660210c893a02
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tokenspeed-triton/default.nix             | 88 +++++++++++++++++++
 .../tokenspeed-triton/no-git.patch            | 10 +++
 pkgs/top-level/python-packages.nix            |  4 +
 3 files changed, 102 insertions(+)
 create mode 100644 pkgs/development/python-modules/tokenspeed-triton/default.nix
 create mode 100644 pkgs/development/python-modules/tokenspeed-triton/no-git.patch

diff --git a/pkgs/development/python-modules/tokenspeed-triton/default.nix b/pkgs/development/python-modules/tokenspeed-triton/default.nix
new file mode 100644
index 000000000000..8298f1f97875
--- /dev/null
+++ b/pkgs/development/python-modules/tokenspeed-triton/default.nix
@@ -0,0 +1,88 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  nanobind,
+  numpy,
+  setuptools,
+
+  # nativeBuildInputs
+  cmake,
+  llvm,
+  ninja,
+  nlohmann_json,
+  writableTmpDirAsHomeHook,
+
+  # buildInputs
+  zlib,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "tokenspeed-triton";
+  version = "3.7.10.post20260531";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "lightseekorg";
+    repo = "triton";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-xsV63z2NtB5BM0rF0J+cnMH2RYzoWkpsSXHQI2nIEdQ=";
+  };
+
+  patches = [
+    ./no-git.patch
+  ];
+
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail "TRITON_VERSION = " "TRITON_VERSION = \"${finalAttrs.version}\" # "
+  ''
+  +
+    # Allow CMake 4
+    # Upstream issue: https://github.com/triton-lang/triton/issues/8245
+    ''
+      substituteInPlace pyproject.toml \
+        --replace-fail "cmake>=3.20,<4.0" "cmake>=3.20" \
+        --replace-fail "nanobind==2.10.2" "nanobind>=2.10.2"
+    '';
+
+  build-system = [
+    nanobind
+    numpy
+    setuptools
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+
+    # Upstream's setup.py tries to write cache somewhere in ~/
+    writableTmpDirAsHomeHook
+  ];
+
+  buildInputs = [
+    zlib
+  ];
+
+  dontUseCmakeConfigure = true;
+
+  env = {
+    TRITON_BUILD_PROTON = false;
+    TRITON_OFFLINE_BUILD = true;
+    LLVM_SYSPATH = llvm;
+    JSON_SYSPATH = nlohmann_json;
+  };
+
+  meta = {
+    description = "Language and compiler for writing highly efficient custom Deep-Learning primitives";
+    homepage = "https://github.com/lightseekorg/triton";
+    downloadPage = "https://github.com/lightseekorg/triton/releases";
+    changelog = "https://github.com/lightseekorg/triton/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ prince213 ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/development/python-modules/tokenspeed-triton/no-git.patch b/pkgs/development/python-modules/tokenspeed-triton/no-git.patch
new file mode 100644
index 000000000000..f2dd1bcb739f
--- /dev/null
+++ b/pkgs/development/python-modules/tokenspeed-triton/no-git.patch
@@ -0,0 +1,10 @@
+--- a/setup.py
++++ b/setup.py
+@@ -42,6 +42,7 @@
+ 
+ def is_git_repo() -> bool:
+     """Return True if this file resides at the root of a git repository."""
++    return False
+     expected_toplevel = Path(__file__).parent.resolve()
+ 
+     try:
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2812a2b0b102..4d13b7ba9adb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19792,6 +19792,10 @@ self: super: with self; {
 
   tokenlib = callPackage ../development/python-modules/tokenlib { };
 
+  tokenspeed-triton = callPackage ../development/python-modules/tokenspeed-triton {
+    llvm = pkgs.tokenspeed-triton-llvm;
+  };
+
   tokentrim = callPackage ../development/python-modules/tokentrim { };
 
   tololib = callPackage ../development/python-modules/tololib { };
