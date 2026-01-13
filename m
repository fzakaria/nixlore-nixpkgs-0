From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python313Packages.getch: init at 1.0
Date: Tue, 13 Jan 2026 18:18:37 +0000
Message-ID: <479770.patch.1bc16bde9473@nixpkgs.nixlore.dev>
In-Reply-To: <479770@nixpkgs.nixlore.dev>
References: <479770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479770/commits/1bc16bde9473d24392aa8f8ec679333dff37ce03
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does single char input, like C getch/getche

https://pypi.org/project/getch/
---
 .../python-modules/getch/default.nix          | 31 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/python-modules/getch/default.nix

diff --git a/pkgs/development/python-modules/getch/default.nix b/pkgs/development/python-modules/getch/default.nix
new file mode 100644
index 000000000000..09bc33523fd1
--- /dev/null
+++ b/pkgs/development/python-modules/getch/default.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "getch";
+  version = "1.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-psInF8EAUc5luPt73bFxr3BbEXXmlKc76VaZD2CJ2LE=";
+  };
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "getch" ];
+
+  # Module has no tests
+  doCheck = false;
+
+  meta = {
+    description = "Does single char input, like C getch/getche";
+    homepage = "https://pypi.org/project/getch/";
+    license = lib.licenses.publicDomain;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 955e34769427..d69e2dc4cdea 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6079,6 +6079,8 @@ self: super: with self; {
 
   get-video-properties = callPackage ../development/python-modules/get-video-properties { };
 
+  getch = callPackage ../development/python-modules/getch { };
+
   getjump = callPackage ../development/python-modules/getjump { };
 
   getkey = callPackage ../development/python-modules/getkey { };
