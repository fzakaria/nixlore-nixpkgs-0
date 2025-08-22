From: =?utf-8?b?QWzDoW4gRi4gTXXDsW96?= <afer.mg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.roifile: init at v2025.5.10
Date: Fri, 22 Aug 2025 18:26:30 +0000
Message-ID: <435944.patch.27881b792e2a@nixpkgs.nixlore.dev>
In-Reply-To: <435944@nixpkgs.nixlore.dev>
References: <435944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435944/commits/27881b792e2a17598ac676af3f5fea12d629ab5d
X-GitHub-Login: afermg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/roifile/default.nix        | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/roifile/default.nix

diff --git a/pkgs/development/python-modules/roifile/default.nix b/pkgs/development/python-modules/roifile/default.nix
new file mode 100644
index 000000000000..144a9dfce119
--- /dev/null
+++ b/pkgs/development/python-modules/roifile/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  numpy,
+  matplotlib,
+  tifffile,
+}:
+
+buildPythonPackage rec {
+  pname = "roifile";
+  version = "v2025.5.10";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "cgohlke";
+    repo = "roifile";
+    tag = version;
+    hash = "sha256-SDsfiNrxWBR7QrGnz0voJEkgYc/oGXgs4t/szse2rFE=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    numpy
+  ];
+
+  optional-dependencies = {
+    all = [
+      matplotlib
+      tifffile
+    ];
+  };
+  pythonImportsCheck = [
+    "roifile"
+  ];
+
+  meta = {
+    description = "Read and write ImageJ ROI format.";
+    homepage = "https://github.com/cgohlke/roifile";
+    changelog = "https://github.com/cgohlke/roifile/blob/master/CHANGES.rst";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ afermg ];
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fbe2f42bad91..7df8964d4b02 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15941,6 +15941,8 @@ self: super: with self; {
 
   rocketchat-api = callPackage ../development/python-modules/rocketchat-api { };
 
+  roifile = callPackage ../development/python-modules/roifile { };
+
   roku = callPackage ../development/python-modules/roku { };
 
   rokuecp = callPackage ../development/python-modules/rokuecp { };
