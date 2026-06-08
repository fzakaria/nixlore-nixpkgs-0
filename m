From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] python3Packages.licomp-dwheeler: init at 0.5.1
Date: Mon, 08 Jun 2026 08:22:20 +0000
Message-ID: <529429.patch.88eebbf39407@nixpkgs.nixlore.dev>
In-Reply-To: <529429@nixpkgs.nixlore.dev>
References: <529429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529429/commits/88eebbf39407ca700627ac5dd67c562fc1b10ce8
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: nix-init
---
 .../licomp-dwheeler/default.nix               | 58 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/development/python-modules/licomp-dwheeler/default.nix

diff --git a/pkgs/development/python-modules/licomp-dwheeler/default.nix b/pkgs/development/python-modules/licomp-dwheeler/default.nix
new file mode 100644
index 000000000000..39fb76e1905d
--- /dev/null
+++ b/pkgs/development/python-modules/licomp-dwheeler/default.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  licomp,
+
+  # tests
+  pytestCheckHook,
+  jsonschema,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "licomp-dwheeler";
+  version = "0.5.1";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "hesa";
+    repo = "licomp-dwheeler";
+    tag = finalAttrs.version;
+    hash = "sha256-p6BSedKqauJCVpkr18UN6oNLwI2NknfJx8FHBIbi3I4=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    licomp
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    jsonschema
+  ];
+
+  pythonImportsCheck = [
+    "licomp_dwheeler"
+  ];
+
+  meta = {
+    description = "Implementation of Licomp using David Wheeler's graph";
+    homepage = "https://github.com/hesa/licomp-dwheeler";
+    changelog = "https://github.com/hesa/licomp-dwheeler/releases/tag/${finalAttrs.src.tag}";
+    license = with lib.licenses; [
+      cc-by-sa-30
+      gpl3Plus
+    ];
+    maintainers = with lib.maintainers; [ eljamm ];
+    teams = with lib.teams; [ ngi ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b009b907e064..6ff3f38c1d16 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9063,6 +9063,8 @@ self: super: with self; {
 
   licomp-doubleopen = callPackage ../development/python-modules/licomp-doubleopen { };
 
+  licomp-dwheeler = callPackage ../development/python-modules/licomp-dwheeler { };
+
   lida = callPackage ../development/python-modules/lida { };
 
   lief = (toPythonModule (pkgs.lief.override { python3 = python; })).py;
