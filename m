From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3Packages.libpff-python: init at 20260926
Date: Sat, 03 Oct 2026 09:52:42 +0000
Message-ID: <569727.patch.a8caac948659@nixpkgs.nixlore.dev>
In-Reply-To: <569727@nixpkgs.nixlore.dev>
References: <569727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569727/commits/a8caac948659ff1cfaed1eace425c5d551ac459c
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/libpff-python/default.nix  | 85 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 87 insertions(+)
 create mode 100644 pkgs/development/python-modules/libpff-python/default.nix

diff --git a/pkgs/development/python-modules/libpff-python/default.nix b/pkgs/development/python-modules/libpff-python/default.nix
new file mode 100644
index 000000000000..88b39237a639
--- /dev/null
+++ b/pkgs/development/python-modules/libpff-python/default.nix
@@ -0,0 +1,85 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  fetchzip,
+  pkg-config,
+  setuptools,
+  autoreconfHook,
+  unittestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "libpff-python";
+  version = "20260926";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  # fetchzip is used to get the full source of libpff, as dependencies are
+  # only provided inside libpff release tarball.
+  # fetchFromGitHub is used to get test data, as there are not provided
+  # inside release tarball.
+  srcs = [
+    (fetchzip {
+      name = "libpff-release";
+      url = "https://github.com/libyal/libpff/releases/download/${finalAttrs.version}/libpff-alpha-${finalAttrs.version}.tar.gz";
+      hash = "sha256-4lddoTUBmGXBFx1fvuki0IYxpal+pR6JC808ctFcckw=";
+    })
+    (fetchFromGitHub {
+      name = "libpff-testdata";
+      owner = "libyal";
+      repo = "testdata";
+      rev = "f018eb7c91c8356123b021ecd28ae894dd500210";
+      hash = "sha256-YiEw0JZxFnKJGEsu+qZZnisHjafUA2HFloPlDH8j0d4=";
+    })
+  ];
+
+  sourceRoot = "libpff-release";
+
+  nativeBuildInputs = [
+    pkg-config
+    autoreconfHook
+  ];
+
+  build-system = [
+    setuptools
+  ];
+
+  nativeCheckInputs = [
+    unittestCheckHook
+  ];
+
+  unittestFlagsArray = [
+    "-s"
+    "tests"
+    "-p"
+    "'pypff*.py'"
+  ];
+
+  pythonImportsCheck = [
+    "pypff"
+  ];
+
+  postUnpack = ''
+    cp libpff-testdata/pst/outlook.pst libpff-release/testdata.pst
+  '';
+
+  preConfigure = ''
+    cat pyproject.toml.in | \
+      sed 's/@VERSION@/${finalAttrs.version}/' > pyproject.toml
+  '';
+
+  preCheck = ''
+    substituteInPlace tests/pypff*.py \
+      --replace-fail 'getattr(unittest, "source", None)' "'$(pwd)/testdata.pst'"
+  '';
+
+  meta = {
+    description = "Library and tools to access the Personal Folder File (PFF) and the Offline Folder File (OFF) format";
+    homepage = "https://github.com/libyal/libpff";
+    downloadPage = "https://github.com/libyal/libpff/releases";
+    changelog = "https://github.com/libyal/libpff/blob/${finalAttrs.version}/ChangeLog";
+    license = lib.licenses.lgpl3Only;
+    maintainers = with lib.maintainers; [ soyouzpanda ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3baf8d54c89d..b71c3e016aef 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9736,6 +9736,8 @@ self: super: with self; {
     pkgsLibpcap = pkgs.libpcap; # Needs the C library
   };
 
+  libpff-python = callPackage ../development/python-modules/libpff-python { };
+
   libpulse = callPackage ../development/python-modules/libpulse { };
 
   libpurecool = callPackage ../development/python-modules/libpurecool { };
