From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] copr-cli: init at 2.5
Date: Mon, 18 May 2026 16:09:42 +0000
Message-ID: <521630.patch.41c4a85a54c5@nixpkgs.nixlore.dev>
In-Reply-To: <521630@nixpkgs.nixlore.dev>
References: <521630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521630/commits/41c4a85a54c5b7c64286bf61b3b2d6d14d886350
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/copr-cli/package.nix          | 65 +++++++++++++++++++
 .../python-modules/copr/default.nix           | 46 +++++++++++++
 .../python-modules/koji/default.nix           | 41 ++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 4 files changed, 156 insertions(+)
 create mode 100644 pkgs/by-name/co/copr-cli/package.nix
 create mode 100644 pkgs/development/python-modules/copr/default.nix
 create mode 100644 pkgs/development/python-modules/koji/default.nix

diff --git a/pkgs/by-name/co/copr-cli/package.nix b/pkgs/by-name/co/copr-cli/package.nix
new file mode 100644
index 000000000000..b6fb3c1e54e4
--- /dev/null
+++ b/pkgs/by-name/co/copr-cli/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  fetchFromGitHub,
+  gitMinimal,
+  gnused,
+  coreutils,
+  nix-update,
+  python3Packages,
+  versionCheckHook,
+  writeShellScript,
+}:
+python3Packages.buildPythonApplication rec {
+  pname = "copr-cli";
+  version = "2.5";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "fedora-copr";
+    repo = "copr";
+    tag = "copr-cli-${version}-1";
+    hash = "sha256-/eFno+EXhZ86g8++um620I1/Zn1niS5yYzn+ZxcR/eg=";
+  };
+
+  sourceRoot = "${src.name}/cli";
+
+  build-system = with python3Packages; [ setuptools ];
+
+  dependencies = with python3Packages; [
+    argcomplete
+    beautifulsoup4
+    copr
+    humanize
+    jinja2
+    koji
+    requests
+    rich
+  ];
+
+  pythonImportsCheck = [ "copr_cli" ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  versionCheckProgramArg = "--version";
+
+  passthru.updateScript = writeShellScript "update-copr-cli" ''
+    latest_tag="$(
+      ${lib.getExe gitMinimal} ls-remote --tags --refs https://github.com/fedora-copr/copr.git 'copr-cli-*' \
+        | ${lib.getExe gnused} -E 's|.*refs/tags/copr-cli-([0-9.]+)-[0-9]+$|\1|' \
+        | ${lib.getExe' coreutils "sort"} -V \
+        | ${lib.getExe' coreutils "tail"} -n 1
+    )"
+    test -n "$latest_tag"
+    ${lib.getExe nix-update} "$UPDATE_NIX_ATTR_PATH" --version "$latest_tag"
+  '';
+
+  meta = {
+    description = "Command-line interface for the Fedora Copr build system";
+    homepage = "https://github.com/fedora-copr/copr";
+    changelog = "https://github.com/fedora-copr/copr/releases/tag/${src.tag}";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ caniko ];
+    mainProgram = "copr-cli";
+  };
+}
diff --git a/pkgs/development/python-modules/copr/default.nix b/pkgs/development/python-modules/copr/default.nix
new file mode 100644
index 000000000000..75bb0b662be0
--- /dev/null
+++ b/pkgs/development/python-modules/copr/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  filelock,
+  munch,
+  requests,
+  requests-gssapi,
+  requests-toolbelt,
+  setuptools,
+}:
+buildPythonPackage rec {
+  pname = "copr";
+  version = "2.6";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "fedora-copr";
+    repo = "copr";
+    tag = "copr-cli-2.5-1";
+    hash = "sha256-/eFno+EXhZ86g8++um620I1/Zn1niS5yYzn+ZxcR/eg=";
+  };
+
+  sourceRoot = "${src.name}/python";
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    filelock
+    munch
+    requests
+    requests-gssapi
+    requests-toolbelt
+    setuptools
+  ];
+
+  pythonImportsCheck = [ "copr" ];
+
+  meta = {
+    description = "Python client for the Fedora Copr build system";
+    homepage = "https://github.com/fedora-copr/copr";
+    changelog = "https://github.com/fedora-copr/copr/releases/tag/${src.tag}";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ caniko ];
+  };
+}
diff --git a/pkgs/development/python-modules/koji/default.nix b/pkgs/development/python-modules/koji/default.nix
new file mode 100644
index 000000000000..1291487efdef
--- /dev/null
+++ b/pkgs/development/python-modules/koji/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  defusedxml,
+  fetchPypi,
+  python-dateutil,
+  requests,
+  requests-gssapi,
+  setuptools,
+  six,
+}:
+buildPythonPackage rec {
+  pname = "koji";
+  version = "1.36.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-SBVSueyarVXjk8bF+S6DS8Iojh2gHqZ+5IymNGbEBJ4=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    defusedxml
+    python-dateutil
+    requests
+    requests-gssapi
+    six
+  ];
+
+  pythonImportsCheck = [ "koji" ];
+
+  meta = {
+    description = "Python library for the Koji build system";
+    homepage = "https://pagure.io/koji/";
+    changelog = "https://pagure.io/koji/blob/koji-${version}/f/docs/source/release_notes/release_notes_${version}.rst";
+    license = lib.licenses.lgpl2Plus;
+    maintainers = with lib.maintainers; [ caniko ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9849ea8c5224..4e0a86ca4b9a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3661,6 +3661,8 @@ self: super: with self; {
 
   copier-template-tester = callPackage ../development/python-modules/copier-template-tester { };
 
+  copr = callPackage ../development/python-modules/copr { };
+
   copykitten = callPackage ../development/python-modules/copykitten { };
 
   coq-tools = callPackage ../development/python-modules/coq-tools { };
@@ -9190,6 +9192,8 @@ self: super: with self; {
 
   knx-telegram-store = callPackage ../development/python-modules/knx-telegram-store { };
 
+  koji = callPackage ../development/python-modules/koji { };
+
   kokoro = callPackage ../development/python-modules/kokoro { };
 
   kombu = callPackage ../development/python-modules/kombu { };
