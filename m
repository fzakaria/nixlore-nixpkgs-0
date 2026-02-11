From: "PedroBrantes" <58346706+PedroBrantes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.xetrack: init at 0.4.3
Date: Wed, 11 Feb 2026 01:50:07 +0000
Message-ID: <489276.patch.faf6a955352a@nixpkgs.nixlore.dev>
In-Reply-To: <489276@nixpkgs.nixlore.dev>
References: <489276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489276/commits/faf6a955352a546fd14a390b659ac901ff4f5f7b
X-GitHub-Login: pedrobrantes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/xetrack/default.nix        | 52 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/xetrack/default.nix

diff --git a/pkgs/development/python-modules/xetrack/default.nix b/pkgs/development/python-modules/xetrack/default.nix
new file mode 100644
index 000000000000..a4a6e221cae4
--- /dev/null
+++ b/pkgs/development/python-modules/xetrack/default.nix
@@ -0,0 +1,52 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, poetry-core
+, setuptools
+, wheel
+, pandas
+, cloudpickle
+, coolname
+, loguru
+, psutil
+, tabulate
+, typer
+, xxhash
+}:
+
+buildPythonPackage rec {
+  pname = "xetrack";
+  version = "0.4.3";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-ABgXA9p3KkhsXHbHWFBUB0G+rqqZcu8QuKj65oSOAYA=";
+  };
+
+  build-system = [
+    poetry-core
+    setuptools
+    wheel
+  ];
+
+  dependencies = [
+    pandas
+    cloudpickle
+    coolname
+    loguru
+    psutil
+    tabulate
+    typer
+    xxhash
+  ];
+
+  pythonImportsCheck = [ "xetrack" ];
+
+  meta = {
+    description = "Lightweight experiment tracking using a local DuckDB or CSV";
+    homepage = "https://pypi.org/project/xetrack/";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ brantes ];
+  };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 63c06d413eb4..1dac0131f5d8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20737,6 +20737,8 @@ self: super: with self; {
 
   xcffib = callPackage ../development/python-modules/xcffib { };
 
+  xetrack = callPackage ../development/python-modules/xetrack { };
+
   xclim = callPackage ../development/python-modules/xclim { };
 
   xdg = callPackage ../development/python-modules/xdg { };
