From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cmake-format: migrate to by-name
Date: Wed, 03 Dec 2025 23:20:04 +0000
Message-ID: <467640.patch.eff08feb684a@nixpkgs.nixlore.dev>
In-Reply-To: <467640@nixpkgs.nixlore.dev>
References: <467640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467640/commits/eff08feb684ab9bf044ffb09aaebe977acfb3341
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cm/cmake-format/package.nix      | 37 +++++++++++++++
 .../tools/cmake-format/default.nix            | 45 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 37 insertions(+), 47 deletions(-)
 create mode 100644 pkgs/by-name/cm/cmake-format/package.nix
 delete mode 100644 pkgs/development/tools/cmake-format/default.nix

diff --git a/pkgs/by-name/cm/cmake-format/package.nix b/pkgs/by-name/cm/cmake-format/package.nix
new file mode 100644
index 000000000000..3070e55bc021
--- /dev/null
+++ b/pkgs/by-name/cm/cmake-format/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  python3Packages,
+  fetchPypi,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "cmake-format";
+  version = "0.6.13";
+  # The source distribution does not build because of missing files.
+  format = "wheel";
+
+  src = fetchPypi {
+    inherit version format;
+    pname = "cmakelang";
+    sha256 = "0kmggnfbv6bba75l3zfzqwk0swi90brjka307m2kcz2w35kr8jvn";
+  };
+
+  dependencies = with python3Packages; [
+    autopep8
+    flake8
+    jinja2
+    pylint
+    pyyaml
+    six
+  ];
+
+  doCheck = false;
+
+  meta = {
+    description = "Source code formatter for cmake listfiles";
+    homepage = "https://github.com/cheshirekow/cmake_format";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ tobim ];
+    mainProgram = "cmake-format";
+  };
+}
diff --git a/pkgs/development/tools/cmake-format/default.nix b/pkgs/development/tools/cmake-format/default.nix
deleted file mode 100644
index 37d7b3219701..000000000000
--- a/pkgs/development/tools/cmake-format/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  lib,
-  buildPythonApplication,
-  fetchPypi,
-  autopep8,
-  flake8,
-  jinja2,
-  pylint,
-  pyyaml,
-  six,
-}:
-
-buildPythonApplication rec {
-  pname = "cmake-format";
-  version = "0.6.13";
-  # The source distribution does not build because of missing files.
-  format = "wheel";
-
-  src = fetchPypi {
-    inherit version format;
-    python = "py3";
-    pname = "cmakelang";
-    sha256 = "0kmggnfbv6bba75l3zfzqwk0swi90brjka307m2kcz2w35kr8jvn";
-  };
-
-  propagatedBuildInputs = [
-    autopep8
-    flake8
-    jinja2
-    pylint
-    pyyaml
-    six
-  ];
-
-  doCheck = false;
-
-  meta = with lib; {
-    description = "Source code formatter for cmake listfiles";
-    homepage = "https://github.com/cheshirekow/cmake_format";
-    license = licenses.gpl3;
-    maintainers = [ maintainers.tobim ];
-    mainProgram = "cmake-format";
-    platforms = platforms.all;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index eb80334a36b6..f2374b9eb2c9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6322,8 +6322,6 @@ with pkgs;
     ];
   };
 
-  cmake-format = python3Packages.callPackage ../development/tools/cmake-format { };
-
   # Does not actually depend on Qt 5
   inherit (plasma5Packages) extra-cmake-modules;
 
