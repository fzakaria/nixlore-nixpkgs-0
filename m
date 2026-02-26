From: "con-f-use" <con-f-use@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] devpi-web: init at 5.0.1
Date: Thu, 26 Feb 2026 21:22:11 +0000
Message-ID: <494489.patch.6594bf0bca44@nixpkgs.nixlore.dev>
In-Reply-To: <494489@nixpkgs.nixlore.dev>
References: <494489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494489/commits/6594bf0bca445c3187acf061700bab08ec8f5c58
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/devpi-web/default.nix      | 84 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 86 insertions(+)
 create mode 100644 pkgs/development/python-modules/devpi-web/default.nix

diff --git a/pkgs/development/python-modules/devpi-web/default.nix b/pkgs/development/python-modules/devpi-web/default.nix
new file mode 100644
index 000000000000..e6c6466ac414
--- /dev/null
+++ b/pkgs/development/python-modules/devpi-web/default.nix
@@ -0,0 +1,84 @@
+{
+  lib,
+  attrs,
+  beautifulsoup4,
+  buildPythonPackage,
+  defusedxml,
+  devpi-common,
+  devpi-server,
+  docutils,
+  fetchFromGitHub,
+  nix-update-script,
+  pygments,
+  pyramid,
+  pyramid-chameleon,
+  pytest-cov-stub,
+  pytestCheckHook,
+  pythonAtLeast,
+  pythonOlder,
+  readme-renderer,
+  setuptools,
+  setuptools-changelog-shortener,
+  tomli,
+  webtest,
+  whoosh,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "devpi-web";
+  version = "5.0.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "devpi";
+    repo = "devpi";
+    tag = "web-${finalAttrs.version}";
+    hash = "sha256-p52uwkXeCPPsnD9BLfqEa8NK4bAfIdpYIzdNgmwucms=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/web";
+
+  build-system = [
+    setuptools
+    setuptools-changelog-shortener
+  ];
+
+  # build-system broken for 3.14, package incompatible <3.13
+  disabled = pythonOlder "3.13" || pythonAtLeast "3.14";
+
+  dependencies = [
+    attrs
+    beautifulsoup4
+    defusedxml
+    devpi-common
+    devpi-server
+    docutils
+    pygments
+    pyramid
+    pyramid-chameleon
+    readme-renderer
+    readme-renderer.optional-dependencies.md
+    tomli
+    whoosh
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-cov-stub
+    webtest
+  ];
+
+  pythonImportsCheck = [ "devpi_web" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://github.com/devpi/devpi";
+    description = "Web view for devpi-server";
+    changelog = "https://github.com/devpi/devpi/blob/${finalAttrs.src.tag}/common/CHANGELOG";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      confus
+    ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 21b64b48e01d..b523b32656e2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3858,6 +3858,8 @@ self: super: with self; {
 
   devpi-ldap = callPackage ../development/python-modules/devpi-ldap { };
 
+  devpi-web = callPackage ../development/python-modules/devpi-web { };
+
   devtools = callPackage ../development/python-modules/devtools { };
 
   dfdiskcache = callPackage ../development/python-modules/dfdiskcache { };
