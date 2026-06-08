From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] python3Packages.licomp-osadl: init at 0.5.1
Date: Mon, 08 Jun 2026 08:22:23 +0000
Message-ID: <529429.patch.65bb792228d0@nixpkgs.nixlore.dev>
In-Reply-To: <529429@nixpkgs.nixlore.dev>
References: <529429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529429/commits/65bb792228d08a29207f24b8f027fc0ba70b122d
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: nix-init
---
 .../python-modules/licomp-osadl/default.nix   | 58 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/development/python-modules/licomp-osadl/default.nix

diff --git a/pkgs/development/python-modules/licomp-osadl/default.nix b/pkgs/development/python-modules/licomp-osadl/default.nix
new file mode 100644
index 000000000000..7796128e0463
--- /dev/null
+++ b/pkgs/development/python-modules/licomp-osadl/default.nix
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
+  pname = "licomp-osadl";
+  version = "0.5.1";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "hesa";
+    repo = "licomp-osadl";
+    tag = finalAttrs.version;
+    hash = "sha256-aWJG7HxYs/8/Km3EpY8/XewCILlgePoKsdJyL8CM6LI=";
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
+    "licomp_osadl"
+  ];
+
+  meta = {
+    description = "Implementation of Licomp using OSADL's matrix";
+    homepage = "https://github.com/hesa/licomp-osadl";
+    changelog = "https://github.com/hesa/licomp-osadl/releases/tag/${finalAttrs.src.tag}";
+    license = with lib.licenses; [
+      cc-by-40
+      gpl3Plus
+    ];
+    maintainers = with lib.maintainers; [ eljamm ];
+    teams = with lib.teams; [ ngi ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 86b8884d53be..c5ec38a8248d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9069,6 +9069,8 @@ self: super: with self; {
 
   licomp-hermione = callPackage ../development/python-modules/licomp-hermione { };
 
+  licomp-osadl = callPackage ../development/python-modules/licomp-osadl { };
+
   lida = callPackage ../development/python-modules/lida { };
 
   lief = (toPythonModule (pkgs.lief.override { python3 = python; })).py;
