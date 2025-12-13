From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tantivy: init at 0.25.1
Date: Sat, 13 Dec 2025 14:25:28 +0000
Message-ID: <470444.patch.5432e1b39ca2@nixpkgs.nixlore.dev>
In-Reply-To: <470444@nixpkgs.nixlore.dev>
References: <470444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470444/commits/5432e1b39ca2ae54c494ba3276655061561dffcd
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tantivy/default.nix        | 69 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 71 insertions(+)
 create mode 100644 pkgs/development/python-modules/tantivy/default.nix

diff --git a/pkgs/development/python-modules/tantivy/default.nix b/pkgs/development/python-modules/tantivy/default.nix
new file mode 100644
index 000000000000..3b7b9a700139
--- /dev/null
+++ b/pkgs/development/python-modules/tantivy/default.nix
@@ -0,0 +1,69 @@
+{
+  lib,
+  pkgs,
+  buildPythonPackage,
+  fetchFromGitHub,
+  rustPlatform,
+
+  # nativeBuildInputs
+  pkg-config,
+
+  # tests
+  mktestdocs,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "tantivy";
+  version = "0.25.1";
+  pyproject = true;
+
+  # # Python sources are not on the main GitHub repo
+  # src = fetchPypi {
+  #   inherit pname version;
+  #   hash = "sha256-aKMxRpmn0Y/PM4tSuujORql93hEoo+R+M/pNt/cfJl4=";
+  # };
+  src = fetchFromGitHub {
+    owner = "quickwit-oss";
+    repo = "tantivy-py";
+    tag = version;
+    hash = "sha256-rayr38TfBYCKDddJabhC+r/jIyqJtpKct81h1z8YPFw=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit pname version src;
+    hash = "sha256-xJdAD/E17mzTkRq5wwNxYtNtv386U1xD4mJhY0LiZFE=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    rustPlatform.cargoSetupHook
+    rustPlatform.maturinBuildHook
+  ];
+
+  buildInputs = [
+    pkgs.zstd
+  ];
+
+  env = {
+    ZSTD_SYS_USE_PKG_CONFIG = true;
+  };
+
+  pythonImportsCheck = [ "tantivy" ];
+
+  preCheck = ''
+    rm -rf tantivy
+  '';
+
+  nativeCheckInputs = [
+    mktestdocs
+    pytestCheckHook
+  ];
+
+  meta = {
+    description = "Official Python bindings for the Tantivy search engine";
+    homepage = "https://pypi.org/project/tantivy/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 31fa5a190bf3..d344e93c4964 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18388,6 +18388,8 @@ self: super: with self; {
 
   tank-utility = callPackage ../development/python-modules/tank-utility { };
 
+  tantivy = callPackage ../development/python-modules/tantivy { };
+
   tappy = callPackage ../development/python-modules/tappy { };
 
   tapsaff = callPackage ../development/python-modules/tapsaff { };
