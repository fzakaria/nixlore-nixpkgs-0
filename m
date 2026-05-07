From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python3Packages.plover-dict-commands: init at 0.2.5
Date: Thu, 07 May 2026 08:29:42 +0000
Message-ID: <517588.patch.43e6dae8a036@nixpkgs.nixlore.dev>
In-Reply-To: <517588@nixpkgs.nixlore.dev>
References: <517588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517588/commits/43e6dae8a0366f15bb9e0e925ece16941139120b
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plover-dict-commands/default.nix          | 52 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/plover-dict-commands/default.nix

diff --git a/pkgs/development/python-modules/plover-dict-commands/default.nix b/pkgs/development/python-modules/plover-dict-commands/default.nix
new file mode 100644
index 000000000000..68e7f0492937
--- /dev/null
+++ b/pkgs/development/python-modules/plover-dict-commands/default.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  setuptools-scm,
+  plover,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "plover-dict-commands";
+  # See https://pypi.org/project/plover-dict-commands/
+  # and https://github.com/KoiOates/plover_dict_commands/issues/4
+  version = "0.2.5";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "KoiOates";
+    repo = "plover_dict_commands";
+    rev = "5dceddc0830fb5a72679d62995f27b2e49850998";
+    hash = "sha256-PXsYMqJz8sxgloEtiwxxt6Eo0hyFp5oW0homIAYPz6A=";
+  };
+
+  postPatch = ''
+    # See https://github.com/KoiOates/plover_dict_commands/issues/4
+    substituteInPlace setup.cfg \
+      --replace-fail "version = 0.2.4" "version = 0.2.5"
+  '';
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    plover
+  ];
+
+  pythonImportsCheck = [
+    "plover_dict_commands"
+  ];
+
+  meta = {
+    description = "Plover plugin for enabling, disabling, and changing the priority of dictionaries";
+    homepage = "https://github.com/KoiOates/plover_dict_commands";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [
+      pandapip1
+      ShamrockLee
+    ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 770ef1bcca24..6903928a725c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12668,6 +12668,8 @@ self: super: with self; {
   # https://github.com/opensteno/plover_plugins_registry/blob/master/unsupported.json
   plover = plover_4;
 
+  plover-dict-commands = callPackage ../development/python-modules/plover-dict-commands { };
+
   plover-stroke = callPackage ../development/python-modules/plover-stroke { };
 
   plover_4 = callPackage ../development/python-modules/plover/4.nix {
