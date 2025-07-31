From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] python3Packages.lorem: init at 0.1.1
Date: Thu, 31 Jul 2025 12:36:39 +0000
Message-ID: <429835.patch.3c8bb1679f78@nixpkgs.nixlore.dev>
In-Reply-To: <429835@nixpkgs.nixlore.dev>
References: <429835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429835/commits/3c8bb1679f78658bab85ddd5632f5b20b6a6d58b
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/lorem/default.nix          | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/lorem/default.nix

diff --git a/pkgs/development/python-modules/lorem/default.nix b/pkgs/development/python-modules/lorem/default.nix
new file mode 100644
index 000000000000..495ab1709def
--- /dev/null
+++ b/pkgs/development/python-modules/lorem/default.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  pythonOlder,
+
+  setuptools,
+
+  unittestCheckHook,
+}:
+
+buildPythonPackage {
+  pname = "lorem";
+  version = "0.1.1";
+  disabled = pythonOlder "3.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "sfischer13";
+    repo = "python-lorem";
+    # no tags in github
+    rev = "abf0d5b6708ea5d84fbbf46bef74907e3a7517f2";
+    hash = "sha256-fPkgNeADa5LvmEebVbJ+Rtfda9kodwvqTzbQsH26ILA=";
+  };
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "lorem" ];
+  nativeCheckInputs = [ unittestCheckHook ];
+
+  meta = {
+    description = "Python library for the generation of random text that looks like Latin";
+    homepage = "https://github.com/sfischer13/python-lorem";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      jk
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3abc7afcb250..67fafc85c0e4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8844,6 +8844,8 @@ self: super: with self; {
 
   loqedapi = callPackage ../development/python-modules/loqedapi { };
 
+  lorem = callPackage ../development/python-modules/lorem { };
+
   loro = callPackage ../development/python-modules/loro { };
 
   losant-rest = callPackage ../development/python-modules/losant-rest { };
