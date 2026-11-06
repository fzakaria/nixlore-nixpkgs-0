From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] python3Packages.fractional-indexing: init at 4.0.0
Date: Fri, 06 Nov 2026 12:36:02 +0000
Message-ID: <583995.patch.064517cd7805@nixpkgs.nixlore.dev>
In-Reply-To: <583995@nixpkgs.nixlore.dev>
References: <583995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583995/commits/064517cd7805976205013d9e6aa895affa33cc0e
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 .../fractional-indexing/default.nix           | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/fractional-indexing/default.nix

diff --git a/pkgs/development/python-modules/fractional-indexing/default.nix b/pkgs/development/python-modules/fractional-indexing/default.nix
new file mode 100644
index 000000000000..1e5a6c0f8228
--- /dev/null
+++ b/pkgs/development/python-modules/fractional-indexing/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  poetry-core,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "fractional-indexing";
+  version = "4.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "httpie";
+    repo = "fractional-indexing-python";
+    tag = finalAttrs.version;
+    hash = "sha256-1/4e+scZ4CMbqEA9NHDVzpRLFMxwa1T1/oClb9x4ri8=";
+  };
+
+  build-system = [
+    poetry-core
+  ];
+
+  # coverage is erroneously listed under [tool.poetry.dependencies] upstream
+  pythonRemoveDeps = [ "coverage" ];
+
+  pythonImportsCheck = [
+    "fractional_indexing"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pytestFlags = [
+    "tests.py"
+  ];
+
+  meta = {
+    description = "Python implementation of fractional indexing";
+    homepage = "https://github.com/httpie/fractional-indexing-python";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ phanirithvij ];
+    # dependency for Karrot https://nlnet.nl/project/Karrot-UX/
+    teams = with lib.teams; [ ngi ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c59df9485296..e2a68afc5bee 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6630,6 +6630,8 @@ self: super: with self; {
 
   fqdn = callPackage ../development/python-modules/fqdn { };
 
+  fractional-indexing = callPackage ../development/python-modules/fractional-indexing { };
+
   free-proxy = callPackage ../development/python-modules/free-proxy { };
 
   freebox-api = callPackage ../development/python-modules/freebox-api { };
