From: =?utf-8?q?Jo=C3=A3o_Santos_Reis?= <joao.reis@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] python3Packages.pytest-mh: init at 1.0.29
Date: Mon, 23 Nov 2026 02:56:49 +0000
Message-ID: <591949.patch.3afa4b97abb6@nixpkgs.nixlore.dev>
In-Reply-To: <591949@nixpkgs.nixlore.dev>
References: <591949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591949/commits/3afa4b97abb6cab2c39d1bca1530896ded8d9332
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f558205f4d5465513db23322461b8bb15def3261)
---
 .../python-modules/pytest-mh/default.nix      | 54 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytest-mh/default.nix

diff --git a/pkgs/development/python-modules/pytest-mh/default.nix b/pkgs/development/python-modules/pytest-mh/default.nix
new file mode 100644
index 000000000000..74104e307408
--- /dev/null
+++ b/pkgs/development/python-modules/pytest-mh/default.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  hatch-vcs,
+  hatch-requirements-txt,
+  ansible-pylibssh,
+  colorama,
+  pytest,
+  pyyaml,
+  gitUpdater,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pytest-mh";
+  version = "1.0.29";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "next-actions";
+    repo = "pytest-mh";
+    tag = finalAttrs.version;
+    hash = "sha256-1QaqHDS+eU1O2aLWtdd6XWxErwqONAPngKe8FqYAmJY=";
+  };
+
+  build-system = [
+    hatchling
+    hatch-vcs
+    hatch-requirements-txt
+  ];
+
+  dependencies = [
+    ansible-pylibssh
+    colorama
+    pytest
+    pyyaml
+  ];
+
+  # Patch requirements.txt out of the package
+  postInstall = ''
+    rm -f $out/lib/python*/site-packages/requirements.txt
+  '';
+
+  passthru.updateScript = gitUpdater { };
+
+  meta = {
+    description = "pytest plugin that allows you to run shell commands and scripts over SSH on remote Linux or Windows hosts";
+    homepage = "https://github.com/next-actions/pytest-mh";
+    changelog = "https://github.com/next-actions/pytest-mh/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ joaosreis ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a558bf63f1df..d642c75ac4b1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15611,6 +15611,8 @@ self: super: with self; {
 
   pytest-metadata = callPackage ../development/python-modules/pytest-metadata { };
 
+  pytest-mh = callPackage ../development/python-modules/pytest-mh { };
+
   pytest-mock = callPackage ../development/python-modules/pytest-mock { };
 
   pytest-mockito = callPackage ../development/python-modules/pytest-mockito { };
