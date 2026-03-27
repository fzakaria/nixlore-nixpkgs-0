From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] {,python3Packages.}rpatool: init at 1.0.0
Date: Fri, 27 Mar 2026 23:34:18 +0000
Message-ID: <504249.patch.3bb0e12822c8@nixpkgs.nixlore.dev>
In-Reply-To: <504249@nixpkgs.nixlore.dev>
References: <504249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504249/commits/3bb0e12822c83ef69c2909f419d559fb3c8c2a66
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/rpatool/default.nix        | 32 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 pkgs/top-level/python-packages.nix            |  2 ++
 3 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/rpatool/default.nix

diff --git a/pkgs/development/python-modules/rpatool/default.nix b/pkgs/development/python-modules/rpatool/default.nix
new file mode 100644
index 000000000000..6d689a5dd2a5
--- /dev/null
+++ b/pkgs/development/python-modules/rpatool/default.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  fetchFromGitea,
+  buildPythonPackage,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "rpatool";
+  version = "1.0.0";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "shiz";
+    repo = "rpatool";
+    tag = "v${version}";
+    hash = "sha256-AHFL0pahwS8/MH13NgPiKtKAP+nBqfbcUVWzV+Jdco0=";
+  };
+
+  pyproject = true;
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "rpatool" ];
+
+  meta = {
+    homepage = "https://codeberg.org/shiz/rpatool";
+    description = "Simple tool allowing you to create, modify and extract Ren'Py Archive (.rpa/.rpi) files";
+    mainProgram = "rpatool";
+    license = lib.licenses.wtfpl;
+    maintainers = with lib.maintainers; [ ulysseszhan ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 13bbd539c786..aa548b191d48 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3357,6 +3357,8 @@ with pkgs;
     inherit (python3Packages) sphinx;
   };
 
+  rpatool = with python3Packages; toPythonApplication rpatool;
+
   rpm = callPackage ../tools/package-management/rpm {
     lua = lua5_4;
   };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ea8eaec3b412..94da802ec293 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17007,6 +17007,8 @@ self: super: with self; {
 
   rowan = callPackage ../development/python-modules/rowan { };
 
+  rpatool = callPackage ../development/python-modules/rpatool { };
+
   rpcq = callPackage ../development/python-modules/rpcq { };
 
   rpdb = callPackage ../development/python-modules/rpdb { };
