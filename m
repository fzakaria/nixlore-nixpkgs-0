From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] python3Packages.licomp-hermione: init at 0.5.2
Date: Mon, 08 Jun 2026 08:22:22 +0000
Message-ID: <529429.patch.8018498ead81@nixpkgs.nixlore.dev>
In-Reply-To: <529429@nixpkgs.nixlore.dev>
References: <529429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529429/commits/8018498ead81ceccb10dfc5f7a7d85c575c9adce
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: nix-init
---
 .../licomp-hermione/default.nix               | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/licomp-hermione/default.nix

diff --git a/pkgs/development/python-modules/licomp-hermione/default.nix b/pkgs/development/python-modules/licomp-hermione/default.nix
new file mode 100644
index 000000000000..9bf2a5f827cf
--- /dev/null
+++ b/pkgs/development/python-modules/licomp-hermione/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  licomp,
+  pytestCheckHook,
+  jsonschema,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "licomp-hermione";
+  version = "0.5.2";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "hesa";
+    repo = "licomp-hermione";
+    tag = finalAttrs.version;
+    hash = "sha256-TIfi7E+BBChOz/EXRJxjFRYavVRPfnSkBHTaiY87k/Y=";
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
+    "licomp_hermione"
+  ];
+
+  meta = {
+    description = "Implementation of Licomp using the Hermine license resource";
+    homepage = "https://github.com/hesa/licomp-hermione";
+    changelog = "https://github.com/hesa/licomp-hermione/releases/tag/${finalAttrs.src.tag}";
+    license = with lib.licenses; [
+      bsd0
+      gpl3Plus
+      odbl
+    ];
+    maintainers = with lib.maintainers; [ eljamm ];
+    teams = with lib.teams; [ ngi ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5f77b3f8349f..86b8884d53be 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9067,6 +9067,8 @@ self: super: with self; {
 
   licomp-gnuguide = callPackage ../development/python-modules/licomp-gnuguide { };
 
+  licomp-hermione = callPackage ../development/python-modules/licomp-hermione { };
+
   lida = callPackage ../development/python-modules/lida { };
 
   lief = (toPythonModule (pkgs.lief.override { python3 = python; })).py;
