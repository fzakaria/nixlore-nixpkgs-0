From: "Vegard Bieker Matthey" <VegardMatthey@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kovidgoyal-langtool: init at 1.3.0
Date: Fri, 04 Dec 2026 02:30:24 +0000
Message-ID: <597300.patch.cb64bc91c2c8@nixpkgs.nixlore.dev>
In-Reply-To: <597300@nixpkgs.nixlore.dev>
References: <597300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597300/commits/cb64bc91c2c8f1d2a4094046bcf52bb3894c1dda
X-GitHub-Login: Ar4m1s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Sonnet 5.5
---
 .../kovidgoyal-langtool/default.nix           | 67 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 69 insertions(+)
 create mode 100644 pkgs/development/python-modules/kovidgoyal-langtool/default.nix

diff --git a/pkgs/development/python-modules/kovidgoyal-langtool/default.nix b/pkgs/development/python-modules/kovidgoyal-langtool/default.nix
new file mode 100644
index 000000000000..8943fff5a6b6
--- /dev/null
+++ b/pkgs/development/python-modules/kovidgoyal-langtool/default.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pytestCheckHook,
+  pytest-xdist,
+  lxml,
+  regex,
+}:
+buildPythonPackage rec {
+  pname = "kovidgoyal-langtool";
+  version = "1.3.0";
+  pyproject = true;
+
+  # with https://github.com/kovidgoyal/langtool/commit/bc951d622e23caf6bb351443dd21fbe496cb95e9 it should be possible to use fetchPypi
+  src = fetchFromGitHub {
+    owner = "kovidgoyal";
+    repo = "langtool";
+    tag = "v${version}";
+    hash = "sha256-wtPn0zhXjzNCFkvzztJhyX2Ymhuef+N04aeFrSEM5t0=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    lxml
+    regex
+  ];
+
+  disabledTests = [
+    "test_jlanguagetool" # uses network
+    "test_diskcache" # uses network
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-xdist
+  ];
+
+  pythonImportsCheck = [ "langtool" ];
+
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail \
+        "env=dict(os.environ, PYTHONHASHSEED='0'))" \
+        "env=dict(os.environ, PYTHONHASHSEED='0'), check=True)"
+
+    # workaround for rule table test
+    substituteInPlace setup.py \
+      --replace-fail \
+        "jobs = os.environ.get('LANGTOOL_RULE_TABLES_JOBS')" \
+        "cmd += ['--languages', 'en']; jobs = os.environ.get('LANGTOOL_RULE_TABLES_JOBS')"
+  '';
+
+  env = {
+    HOME = "/tmp";
+  };
+
+  meta = {
+    homepage = "https://pypi.org/project/kovidgoyal-langtool";
+    changelog = "https://github.com/kovidgoyal/langtool/releases/tag/v${version}";
+    description = "Grammar and style checking based on LanguageTool rules, ported to Python with a C extension";
+    license = lib.licenses.lgpl21Plus;
+    maintainers = with lib.maintainers; [ ar4m1s ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3118b82fb5aa..ff858fd53317 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9459,6 +9459,8 @@ self: super: with self; {
 
   kotsu = callPackage ../development/python-modules/kotsu { };
 
+  kovidgoyal-langtool = callPackage ../development/python-modules/kovidgoyal-langtool { };
+
   krakenex = callPackage ../development/python-modules/krakenex { };
 
   krb5 = callPackage ../development/python-modules/krb5 { krb5-c = pkgs.krb5; };
