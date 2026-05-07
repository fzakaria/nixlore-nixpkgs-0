From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sosreport: 4.9.1 -> 4.11.1
Date: Thu, 07 May 2026 20:05:37 +0000
Message-ID: <517798.patch.1033d3c9b195@nixpkgs.nixlore.dev>
In-Reply-To: <517798@nixpkgs.nixlore.dev>
References: <517798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517798/commits/1033d3c9b1953ce20e96b3dd27c9b4c0cb4e8cfa
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sosreport/os-release.patch |  9 +++++++++
 pkgs/by-name/so/sosreport/package.nix      | 10 ++++++++--
 2 files changed, 17 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/so/sosreport/os-release.patch

diff --git a/pkgs/by-name/so/sosreport/os-release.patch b/pkgs/by-name/so/sosreport/os-release.patch
new file mode 100644
index 000000000000..212727c0772d
--- /dev/null
+++ b/pkgs/by-name/so/sosreport/os-release.patch
@@ -0,0 +1,9 @@
+--- a/sos/policies/distros/__init__.py
++++ b/sos/policies/distros/__init__.py
+@@ -128,6 +128,8 @@
+             return True
+         # next check os-release for a NAME or ID value we expect
++        if not os.path.exists(OS_RELEASE):
++            return False
+         with open(OS_RELEASE, "r", encoding='utf-8') as f:
+             return _check_release(f.read())
diff --git a/pkgs/by-name/so/sosreport/package.nix b/pkgs/by-name/so/sosreport/package.nix
index af8f7c768f2d..7dc13ab50d97 100644
--- a/pkgs/by-name/so/sosreport/package.nix
+++ b/pkgs/by-name/so/sosreport/package.nix
@@ -7,18 +7,22 @@
 
 python3Packages.buildPythonPackage rec {
   pname = "sosreport";
-  version = "4.9.1";
+  version = "4.11.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sosreport";
     repo = "sos";
     tag = version;
-    hash = "sha256-97S8b4PfjUN8uzvp01PGCLs4J3CbwpJsgBKtY8kI0HE=";
+    hash = "sha256-HKGGA9SHCJjAaCPduPx1plUJ10nt3JYAr10J/69Sm/0=";
   };
 
   build-system = [ python3Packages.setuptools ];
 
+  patches = [
+    ./os-release.patch
+  ];
+
   nativeBuildInputs = [
     gettext
   ];
@@ -26,6 +30,7 @@ python3Packages.buildPythonPackage rec {
   dependencies = with python3Packages; [
     packaging
     pexpect
+    python-magic
     pyyaml
   ];
 
@@ -43,5 +48,6 @@ python3Packages.buildPythonPackage rec {
     homepage = "https://github.com/sosreport/sos";
     license = lib.licenses.gpl2Plus;
     maintainers = [ ];
+    platforms = lib.platforms.linux;
   };
 }
