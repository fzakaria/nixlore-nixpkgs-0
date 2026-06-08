From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] {python3Packages.,}licomp-toolkit: init at 0.5.20
Date: Mon, 08 Jun 2026 08:22:27 +0000
Message-ID: <529429.patch.c913cd16d4a3@nixpkgs.nixlore.dev>
In-Reply-To: <529429@nixpkgs.nixlore.dev>
References: <529429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529429/commits/c913cd16d4a35bc7cdeb9e12d68d0f6a3905f629
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: nix-init
---
 pkgs/by-name/li/licomp-toolkit/package.nix    |  3 +
 .../python-modules/licomp-toolkit/default.nix | 79 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 84 insertions(+)
 create mode 100644 pkgs/by-name/li/licomp-toolkit/package.nix
 create mode 100644 pkgs/development/python-modules/licomp-toolkit/default.nix

diff --git a/pkgs/by-name/li/licomp-toolkit/package.nix b/pkgs/by-name/li/licomp-toolkit/package.nix
new file mode 100644
index 000000000000..e1205fa3a563
--- /dev/null
+++ b/pkgs/by-name/li/licomp-toolkit/package.nix
@@ -0,0 +1,3 @@
+{ python3Packages }:
+
+python3Packages.toPythonApplication python3Packages.licomp-toolkit
diff --git a/pkgs/development/python-modules/licomp-toolkit/default.nix b/pkgs/development/python-modules/licomp-toolkit/default.nix
new file mode 100644
index 000000000000..f34d8ea1d8c5
--- /dev/null
+++ b/pkgs/development/python-modules/licomp-toolkit/default.nix
@@ -0,0 +1,79 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitea,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  foss-flame,
+  licomp,
+  licomp-doubleopen,
+  licomp-dwheeler,
+  licomp-gnuguide,
+  licomp-hermione,
+  licomp-osadl,
+  licomp-oslc-handbook,
+  licomp-proprietary,
+  licomp-reclicense,
+  pyyaml,
+
+  # tests
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "licomp-toolkit";
+  version = "0.5.20";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "software-compliance-org";
+    repo = "licomp-toolkit";
+    tag = finalAttrs.version;
+    hash = "sha256-E6ehhQj1EcpW+8Cf2b+dtYSCH7fQ/AgS8uWIN4ipeCQ=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    foss-flame
+    licomp
+    licomp-doubleopen
+    licomp-dwheeler
+    licomp-gnuguide
+    licomp-hermione
+    licomp-osadl
+    licomp-oslc-handbook
+    licomp-proprietary
+    licomp-reclicense
+    pyyaml
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "licomp_toolkit"
+  ];
+
+  meta = {
+    description = "Python module and program to check compatibility between two licenses with context";
+    homepage = "https://codeberg.org/software-compliance-org/licomp-toolkit";
+    mainProgram = "licomp-toolkit";
+    license = with lib.licenses; [
+      gpl3Plus
+    ];
+    maintainers = with lib.maintainers; [ eljamm ];
+    teams = with lib.teams; [ ngi ];
+    # TODO: remove when this is resolved:
+    # https://github.com/hesa/licomp-oslc-handbook/issues/4
+    badPlatforms = lib.platforms.darwin;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 60a9f05a10f5..5b4b56834eda 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9077,6 +9077,8 @@ self: super: with self; {
 
   licomp-reclicense = callPackage ../development/python-modules/licomp-reclicense { };
 
+  licomp-toolkit = callPackage ../development/python-modules/licomp-toolkit { };
+
   lida = callPackage ../development/python-modules/lida { };
 
   lief = (toPythonModule (pkgs.lief.override { python3 = python; })).py;
