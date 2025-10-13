From: "Jonathan Berrisch" <Jonathan@Berrisch.biz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.xsdata-pydantic: init at 24.5
Date: Mon, 13 Oct 2025 18:24:27 +0000
Message-ID: <451742.patch.df3b829c1acf@nixpkgs.nixlore.dev>
In-Reply-To: <451742@nixpkgs.nixlore.dev>
References: <451742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451742/commits/df3b829c1acfef52eb85fa40fd4f80afe5466624
X-GitHub-Login: BerriJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sigmanificient <edhyjox@gmail.com>
Co-authored-by: Sandro Jäckel <sandro.jaeckel@gmail.com>
---
 .../xsdata-pydantic/default.nix               | 55 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/python-modules/xsdata-pydantic/default.nix

diff --git a/pkgs/development/python-modules/xsdata-pydantic/default.nix b/pkgs/development/python-modules/xsdata-pydantic/default.nix
new file mode 100644
index 000000000000..9a1c3774c193
--- /dev/null
+++ b/pkgs/development/python-modules/xsdata-pydantic/default.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pytestCheckHook,
+  xsdata,
+  pydantic,
+  click,
+  click-default-group,
+  jinja2,
+  docformatter,
+  toposort,
+}:
+
+buildPythonPackage rec {
+  pname = "xsdata-pydantic";
+  version = "24.5";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "tefra";
+    repo = "xsdata-pydantic";
+    tag = "v${version}";
+    hash = "sha256-ExgAXQRNfGQRSZdMuWc8ldJPqz+3c4Imgu75KXLXHNk=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    xsdata
+    pydantic
+  ];
+
+  nativeCheckInputs = [
+    click
+    click-default-group
+    docformatter
+    jinja2
+    toposort
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "xsdata_pydantic"
+  ];
+
+  meta = {
+    description = "Naive XML & JSON Bindings for python pydantic classes!";
+    homepage = "https://github.com/tefra/xsdata-pydantic";
+    maintainers = with lib.maintainers; [ berrij ];
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 41059f238981..ccca359cd334 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20471,6 +20471,8 @@ self: super: with self; {
 
   xsdata = callPackage ../development/python-modules/xsdata { };
 
+  xsdata-pydantic = callPackage ../development/python-modules/xsdata-pydantic { };
+
   xstatic = callPackage ../development/python-modules/xstatic { };
 
   xstatic-asciinema-player = callPackage ../development/python-modules/xstatic-asciinema-player { };
