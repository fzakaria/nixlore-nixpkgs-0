From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-flint: init at 0.9.0
Date: Sat, 24 Oct 2026 10:02:52 +0000
Message-ID: <578245.patch.621880aa866e@nixpkgs.nixlore.dev>
In-Reply-To: <578245@nixpkgs.nixlore.dev>
References: <578245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578245/commits/621880aa866e3386edb7c62b1088ad281f78afa3
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../python-modules/python-flint/default.nix   | 72 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 74 insertions(+)
 create mode 100644 pkgs/development/python-modules/python-flint/default.nix

diff --git a/pkgs/development/python-modules/python-flint/default.nix b/pkgs/development/python-modules/python-flint/default.nix
new file mode 100644
index 000000000000..a52fd8e8406e
--- /dev/null
+++ b/pkgs/development/python-modules/python-flint/default.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  cython,
+  meson-python,
+  pkg-config,
+
+  # buildInputs
+  flint,
+  gmp,
+  mpfr,
+
+  # tests
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "python-flint";
+  version = "0.9.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "flintlib";
+    repo = "python-flint";
+    tag = finalAttrs.version;
+    hash = "sha256-egcBhNjNP6+zyYctagAqSAD1w58ux6nW9BJklOO5NMQ=";
+  };
+
+  # Upstream caps Cython to tested versions (<3.3)
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail '"cython >=3.1,<3.3"' '"cython >=3.1"'
+  '';
+
+  build-system = [
+    cython
+    meson-python
+  ];
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    flint
+    gmp
+    mpfr
+  ];
+
+  # Upstream caps flint (<3.7) and Cython (<3.3) to tested versions
+  mesonFlags = [ "-Dflint_version_check=false" ];
+
+  pythonImportsCheck = [ "flint" ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  # Run the test suite shipped with the installed package
+  pytestFlags = [
+    "--pyargs"
+    "flint.test"
+  ];
+
+  meta = {
+    description = "Python bindings for FLINT and Arb";
+    homepage = "https://github.com/flintlib/python-flint";
+    changelog = "https://github.com/flintlib/python-flint/blob/${finalAttrs.src.tag}/README.md#changelog";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3c5ababd40d5..5a5b02303605 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17035,6 +17035,8 @@ self: super: with self; {
 
   python-ffmpeg = callPackage ../development/python-modules/python-ffmpeg { };
 
+  python-flint = callPackage ../development/python-modules/python-flint { };
+
   python-flirt = callPackage ../development/python-modules/python-flirt { };
 
   python-fontconfig = callPackage ../development/python-modules/python-fontconfig { };
