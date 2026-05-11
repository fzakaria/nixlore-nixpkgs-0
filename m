From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/43] psrecord: migrate to by-name
Date: Mon, 11 May 2026 22:15:29 +0000
Message-ID: <519173.patch.860dadfe1c33@nixpkgs.nixlore.dev>
In-Reply-To: <519173@nixpkgs.nixlore.dev>
References: <519173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519173/commits/860dadfe1c335c777419913c332daae54ec4e148
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ps/psrecord/package.nix | 39 ++++++++++++++++++++++++++
 pkgs/tools/misc/psrecord/default.nix | 41 ----------------------------
 pkgs/top-level/all-packages.nix      |  2 --
 3 files changed, 39 insertions(+), 43 deletions(-)
 create mode 100644 pkgs/by-name/ps/psrecord/package.nix
 delete mode 100644 pkgs/tools/misc/psrecord/default.nix

diff --git a/pkgs/by-name/ps/psrecord/package.nix b/pkgs/by-name/ps/psrecord/package.nix
new file mode 100644
index 000000000000..8bb466844111
--- /dev/null
+++ b/pkgs/by-name/ps/psrecord/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  python3Packages,
+  fetchPypi,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "psrecord";
+  version = "1.2";
+  format = "setuptools";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "5d48410e543b71e5dc4677705acc2a753db65814d3ccbdfbca8d5d3a09b053b1";
+  };
+
+  propagatedBuildInputs = [
+    python3Packages.psutil
+    python3Packages.matplotlib
+  ];
+
+  nativeCheckInputs = [
+    python3Packages.pytest
+  ];
+
+  checkPhase = ''
+    runHook preCheck
+    pytest psrecord
+    runHook postCheck
+  '';
+
+  meta = {
+    description = "Record the CPU and memory activity of a process";
+    homepage = "https://github.com/astrofrog/psrecord";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ johnazoidberg ];
+    mainProgram = "psrecord";
+  };
+}
diff --git a/pkgs/tools/misc/psrecord/default.nix b/pkgs/tools/misc/psrecord/default.nix
deleted file mode 100644
index 8ad799f85d67..000000000000
--- a/pkgs/tools/misc/psrecord/default.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  lib,
-  buildPythonApplication,
-  fetchPypi,
-  psutil,
-  matplotlib,
-  pytest,
-}:
-buildPythonApplication rec {
-  pname = "psrecord";
-  version = "1.2";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "5d48410e543b71e5dc4677705acc2a753db65814d3ccbdfbca8d5d3a09b053b1";
-  };
-
-  propagatedBuildInputs = [
-    psutil
-    matplotlib
-  ];
-
-  nativeCheckInputs = [
-    pytest
-  ];
-
-  checkPhase = ''
-    runHook preCheck
-    pytest psrecord
-    runHook postCheck
-  '';
-
-  meta = {
-    description = "Record the CPU and memory activity of a process";
-    homepage = "https://github.com/astrofrog/psrecord";
-    license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [ johnazoidberg ];
-    mainProgram = "psrecord";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 97416602df23..1123dbae9d27 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1870,8 +1870,6 @@ with pkgs;
 
   pixcat = with python3Packages; toPythonApplication pixcat;
 
-  psrecord = python3Packages.callPackage ../tools/misc/psrecord { };
-
   remarkable-mouse = python3Packages.callPackage ../applications/misc/remarkable/remarkable-mouse { };
 
   ropgadget = with python3Packages; toPythonApplication ropgadget;
