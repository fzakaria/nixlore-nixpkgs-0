From: "Daniel Fahey" <daniel.fahey@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.breame: init at 0.1.2-unstable-2021-10-04
Date: Tue, 13 Jan 2026 12:14:11 +0000
Message-ID: <479656.patch.d2555f55631f@nixpkgs.nixlore.dev>
In-Reply-To: <479656@nixpkgs.nixlore.dev>
References: <479656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479656/commits/d2555f55631f1f944e10d40e726dccad2965c677
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/breame/default.nix         | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/breame/default.nix

diff --git a/pkgs/development/python-modules/breame/default.nix b/pkgs/development/python-modules/breame/default.nix
new file mode 100644
index 000000000000..5db72ee1bebd
--- /dev/null
+++ b/pkgs/development/python-modules/breame/default.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "breame";
+  version = "0.1.2-unstable-2021-10-04"; # no tagged release upstream
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "cdpierse";
+    repo = "breame";
+    rev = "1bd0758ff625b155e5bc3687e6c614a8755b0e6d";
+    hash = "sha256-5iUjqftI0C+LN2H84Ch0fsdEGrqWWp9gu5LzJkSoIZM=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  pythonImportsCheck = [
+    "breame"
+  ];
+
+  meta = {
+    description = "British and American English tooling for detecting and providing definitions for words with dual spellings";
+    homepage = "https://github.com/cdpierse/breame";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ daniel-fahey ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a2bbbc404c6b..1180f8ef7cf6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2235,6 +2235,8 @@ self: super: with self; {
 
   brax = callPackage ../development/python-modules/brax { };
 
+  breame = callPackage ../development/python-modules/breame { };
+
   breathe = callPackage ../development/python-modules/breathe { };
 
   breezy = callPackage ../development/python-modules/breezy { };
