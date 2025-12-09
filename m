From: =?utf-8?q?MrSm=C3=B6r?= <66489839+MrSmoer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.libdebug: init at 0.9.0
Date: Tue, 09 Dec 2025 20:57:04 +0000
Message-ID: <469398.patch.0559d6b958f3@nixpkgs.nixlore.dev>
In-Reply-To: <469398@nixpkgs.nixlore.dev>
References: <469398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469398/commits/0559d6b958f331de3ef86e35141bc06b22d94bbd
X-GitHub-Login: MrSmoer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/libdebug/default.nix       | 71 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 73 insertions(+)
 create mode 100644 pkgs/development/python-modules/libdebug/default.nix

diff --git a/pkgs/development/python-modules/libdebug/default.nix b/pkgs/development/python-modules/libdebug/default.nix
new file mode 100644
index 000000000000..20b54dde82a8
--- /dev/null
+++ b/pkgs/development/python-modules/libdebug/default.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  buildPythonPackage,
+  cmake,
+  elfutils,
+  fetchFromGitHub,
+  libdwarf,
+  libiberty,
+  nanobind,
+  ninja,
+  pkg-config,
+  prompt-toolkit,
+  psutil,
+  pyelftools,
+  requests,
+  scikit-build-core,
+  typing-extensions,
+  writableTmpDirAsHomeHook,
+  zlib,
+  zstd,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "libdebug";
+  version = "0.9.0";
+
+  src = fetchFromGitHub {
+    owner = "libdebug";
+    repo = "libdebug";
+    tag = finalAttrs.version;
+
+    hash = "sha256-J0ETzqAGufsZyW+XDhJCKwX1rrmDBwlAicvBb1AAiIQ=";
+  };
+
+  dontUseCmakeConfigure = true;
+  pyproject = true;
+  build-system = [ scikit-build-core ];
+
+  buildInputs = [
+    libdwarf
+    elfutils
+    zstd
+    libiberty
+    zlib
+  ];
+
+  dependencies = [
+    psutil
+    pyelftools
+    requests
+    prompt-toolkit
+    nanobind
+    typing-extensions
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+    cmake
+    ninja
+  ];
+
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
+
+  pythonImportsCheck = [ "libdebug" ];
+  meta = {
+    homepage = "https://github.com/libdebug/libdebug";
+    description = "Programmatic debugging of userland Linux binaries";
+    maintainers = with lib.maintainers; [ mrsmoer ];
+    license = lib.licenses.mit;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 85854a912bbd..ff61fd3f8a4a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8477,6 +8477,8 @@ self: super: with self; {
 
   libcst = callPackage ../development/python-modules/libcst { };
 
+  libdebug = callPackage ../development/python-modules/libdebug { inherit (pkgs) zstd; };
+
   libdnf = lib.pipe pkgs.libdnf [
     toPythonModule
     (
