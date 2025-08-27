From: "Brian McGillion" <bmg.avoin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.qemu-qmp: init at 0.0.3
Date: Wed, 27 Aug 2025 14:07:08 +0000
Message-ID: <437531.patch.7aa0280e7e0f@nixpkgs.nixlore.dev>
In-Reply-To: <437531@nixpkgs.nixlore.dev>
References: <437531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437531/commits/7aa0280e7e0f96eadf2f33810ad48ec409b6960f
X-GitHub-Login: brianmcgillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package for interactive communications with QEMU.

Signed-off-by: Brian McGillion <bmg.avoin@gmail.com>
---
 .../python-modules/qemu-qmp/default.nix       | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/qemu-qmp/default.nix

diff --git a/pkgs/development/python-modules/qemu-qmp/default.nix b/pkgs/development/python-modules/qemu-qmp/default.nix
new file mode 100644
index 000000000000..48fe24d08612
--- /dev/null
+++ b/pkgs/development/python-modules/qemu-qmp/default.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitLab,
+  setuptools,
+  setuptools-scm,
+}:
+
+buildPythonPackage rec {
+  pname = "qemu-qmp";
+  version = "0.0.3";
+  pyproject = true;
+
+  src = fetchFromGitLab {
+    owner = "qemu-project";
+    repo = "python-qemu-qmp";
+    tag = "v${version}";
+    hash = "sha256-NOtBea81hv+swJyx8Mv2MIqoK4/K5vyMiN12hhDEpJY=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  pythonImportsCheck = [ "qemu.qmp" ];
+
+  meta = {
+    description = "Asyncio library for communicating with QEMU Monitor Protocol (“QMP”) servers";
+    # no changelog, included in the README of the homepage
+    homepage = "https://gitlab.com/qemu-project/python-qemu-qmp";
+    license = with lib.licenses; [
+      lgpl2Plus
+      gpl2Only
+    ];
+
+    maintainers = with lib.maintainers; [ brianmcgillion ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a96dff3fb2c4..5c14aa555ada 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15333,6 +15333,8 @@ self: super: with self; {
 
   qemu = callPackage ../development/python-modules/qemu { qemu = pkgs.qemu; };
 
+  qemu-qmp = callPackage ../development/python-modules/qemu-qmp { };
+
   qgrid = callPackage ../development/python-modules/qgrid { };
 
   qiling = callPackage ../development/python-modules/qiling { };
