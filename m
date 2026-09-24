From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] python3Packages.yclade: init at 0.7.0
Date: Thu, 24 Sep 2026 10:48:27 +0000
Message-ID: <566475.patch.526802b88ccf@nixpkgs.nixlore.dev>
In-Reply-To: <566475@nixpkgs.nixlore.dev>
References: <566475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566475/commits/526802b88ccfaf71734adf884931085a3a954f03
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/DavidMStraub/yclade
---
 .../python-modules/yclade/default.nix         | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/yclade/default.nix

diff --git a/pkgs/development/python-modules/yclade/default.nix b/pkgs/development/python-modules/yclade/default.nix
new file mode 100644
index 000000000000..d09912241502
--- /dev/null
+++ b/pkgs/development/python-modules/yclade/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  networkx,
+  platformdirs,
+  pytestCheckHook,
+  setuptools-scm,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "yclade";
+  version = "0.7.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "DavidMStraub";
+    repo = "yclade";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-YtFvSxMwOxgdaAVY5Vfyyz5B2KP0DcEBB09APAO8yuY=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    networkx
+    platformdirs
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "yclade" ];
+
+  meta = {
+    description = "Python library to determine Y DNA haplogroups from SNP data";
+    homepage = "https://github.com/DavidMStraub/yclade";
+    changelog = "https://github.com/DavidMStraub/yclade/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ anthonyroussel ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5be6b3b602c5..2b9a06fea1c3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -23209,6 +23209,8 @@ self: super: with self; {
 
   yaxmldiff = callPackage ../development/python-modules/yaxmldiff { };
 
+  yclade = callPackage ../development/python-modules/yclade { };
+
   ydata-profiling = callPackage ../development/python-modules/ydata-profiling { };
 
   ydiff = callPackage ../development/python-modules/ydiff { };
