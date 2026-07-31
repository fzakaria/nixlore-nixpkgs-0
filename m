From: "tropf" <tropf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.pystitch: init at 1.0.1
Date: Fri, 31 Jul 2026 13:04:16 +0000
Message-ID: <547750.patch.0bc160f2606b@nixpkgs.nixlore.dev>
In-Reply-To: <547750@nixpkgs.nixlore.dev>
References: <547750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547750/commits/0bc160f2606b58d1b541b776ec7bdc4df15cc558
X-GitHub-Login: tropf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream with the inkstitch project, pystitch takes the place of
pyembroidery. Hence, this packaging re-uses the pyembroidery packaging.

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 .../python-modules/pystitch/default.nix       | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/pystitch/default.nix

diff --git a/pkgs/development/python-modules/pystitch/default.nix b/pkgs/development/python-modules/pystitch/default.nix
new file mode 100644
index 000000000000..cf163133306a
--- /dev/null
+++ b/pkgs/development/python-modules/pystitch/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pystitch";
+  version = "1.0.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "inkstitch";
+    repo = "pystitch";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-fVJ2RvrCrGl2k8YMjr6wTShqB8iSZBN5WaYdQ4F/iWc=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  meta = {
+    description = "Python library for the reading and writing of embroidery files";
+    homepage = "https://github.com/inkstitch/pystitch";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      pluiedev
+      tropf
+    ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e2239d01483c..e8074e264217 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15957,6 +15957,8 @@ self: super: with self; {
 
   pystiebeleltron = callPackage ../development/python-modules/pystiebeleltron { };
 
+  pystitch = callPackage ../development/python-modules/pystitch { };
+
   pystray = callPackage ../development/python-modules/pystray { };
 
   pysubs2 = callPackage ../development/python-modules/pysubs2 { };
