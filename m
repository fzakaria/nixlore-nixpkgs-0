From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/28] python3Packages.dehinter: migrate to by-name
Date: Fri, 23 Jan 2026 01:28:40 +0000
Message-ID: <482889.patch.79cf39b52cb5@nixpkgs.nixlore.dev>
In-Reply-To: <482889@nixpkgs.nixlore.dev>
References: <482889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482889/commits/79cf39b52cb5a0290357e084377049fad8cc11e6
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/dehinter/package.nix          |  4 +++
 pkgs/by-name/de/dehinter/unwrapped.nix        | 33 +++++++++++++++++++
 .../python-modules/dehinter/default.nix       | 33 -------------------
 pkgs/top-level/all-packages.nix               |  2 --
 pkgs/top-level/python-packages.nix            |  2 +-
 5 files changed, 38 insertions(+), 36 deletions(-)
 create mode 100644 pkgs/by-name/de/dehinter/package.nix
 create mode 100644 pkgs/by-name/de/dehinter/unwrapped.nix
 delete mode 100644 pkgs/development/python-modules/dehinter/default.nix

diff --git a/pkgs/by-name/de/dehinter/package.nix b/pkgs/by-name/de/dehinter/package.nix
new file mode 100644
index 000000000000..84057bf8048c
--- /dev/null
+++ b/pkgs/by-name/de/dehinter/package.nix
@@ -0,0 +1,4 @@
+{
+  python3Packages,
+}:
+python3Packages.toPythonApplication python3Packages.dehinter
diff --git a/pkgs/by-name/de/dehinter/unwrapped.nix b/pkgs/by-name/de/dehinter/unwrapped.nix
new file mode 100644
index 000000000000..21eba3ec6309
--- /dev/null
+++ b/pkgs/by-name/de/dehinter/unwrapped.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  fonttools,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "dehinter";
+  version = "4.0.0";
+  format = "setuptools";
+
+  # PyPI source tarballs omit tests, fetch from Github instead
+  src = fetchFromGitHub {
+    owner = "source-foundry";
+    repo = "dehinter";
+    rev = "v${version}";
+    hash = "sha256-l988SW6OWKXzJK0WGAJZR/QDFvgnSir+5TwMMvFcOxg=";
+  };
+
+  propagatedBuildInputs = [ fonttools ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  meta = {
+    description = "Utility for removing hinting data from TrueType and OpenType fonts";
+    mainProgram = "dehinter";
+    homepage = "https://github.com/source-foundry/dehinter";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ danc86 ];
+  };
+}
diff --git a/pkgs/development/python-modules/dehinter/default.nix b/pkgs/development/python-modules/dehinter/default.nix
deleted file mode 100644
index 21eba3ec6309..000000000000
--- a/pkgs/development/python-modules/dehinter/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  fonttools,
-  pytestCheckHook,
-}:
-
-buildPythonPackage rec {
-  pname = "dehinter";
-  version = "4.0.0";
-  format = "setuptools";
-
-  # PyPI source tarballs omit tests, fetch from Github instead
-  src = fetchFromGitHub {
-    owner = "source-foundry";
-    repo = "dehinter";
-    rev = "v${version}";
-    hash = "sha256-l988SW6OWKXzJK0WGAJZR/QDFvgnSir+5TwMMvFcOxg=";
-  };
-
-  propagatedBuildInputs = [ fonttools ];
-
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  meta = {
-    description = "Utility for removing hinting data from TrueType and OpenType fonts";
-    mainProgram = "dehinter";
-    homepage = "https://github.com/source-foundry/dehinter";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ danc86 ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d86c2ab690ab..c862586c74c0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -993,8 +993,6 @@ with pkgs;
     studioVariant = true;
   };
 
-  dehinter = with python3Packages; toPythonApplication dehinter;
-
   gamescope-wsi = callPackage ../by-name/ga/gamescope/package.nix {
     enableExecutable = false;
     enableWsi = true;
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4dd58feca767..491b7cff7f85 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3804,7 +3804,7 @@ self: super: with self; {
 
   defusedxml = callPackage ../development/python-modules/defusedxml { };
 
-  dehinter = callPackage ../development/python-modules/dehinter { };
+  dehinter = callPackage ../by-name/de/dehinter/unwrapped.nix { };
 
   deid = callPackage ../development/python-modules/deid { };
 
