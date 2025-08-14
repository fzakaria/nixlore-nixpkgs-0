From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.rtmapi: init at 0.7.2
Date: Thu, 14 Aug 2025 03:33:27 +0000
Message-ID: <433548.patch.72417d379135@nixpkgs.nixlore.dev>
In-Reply-To: <433548@nixpkgs.nixlore.dev>
References: <433548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433548/commits/72417d379135d2b6ac73285fccf2ed0e5d9f1cdc
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/rtmapi/default.nix         | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/rtmapi/default.nix

diff --git a/pkgs/development/python-modules/rtmapi/default.nix b/pkgs/development/python-modules/rtmapi/default.nix
new file mode 100644
index 000000000000..17bc6465fadd
--- /dev/null
+++ b/pkgs/development/python-modules/rtmapi/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromBitbucket,
+  setuptools,
+  httplib2,
+}:
+
+buildPythonPackage rec {
+  pname = "rtmapi";
+  version = "0.7.2";
+  pyproject = true;
+
+  src = fetchFromBitbucket {
+    owner = "rtmapi";
+    repo = "rtmapi";
+    rev = "release-${version}";
+    hash = "sha256-+aJ7T5bE+N9bINf6S3v48wUGXQ/ikz1Xb15xWbConT4=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    httplib2
+  ];
+
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail "use_2to3=True," ""
+  '';
+
+  # package has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "rtmapi" ];
+
+  meta = {
+    description = "API package for rememberthemilk.com";
+    homepage = "https://bitbucket.org/rtmapi/rtmapi";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 075037751fe6..0d0fa77fb8f0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15979,6 +15979,8 @@ self: super: with self; {
 
   rtfunicode = callPackage ../development/python-modules/rtfunicode { };
 
+  rtmapi = callPackage ../development/python-modules/rtmapi { };
+
   rtmidi-python = callPackage ../development/python-modules/rtmidi-python { };
 
   rtmixer = callPackage ../development/python-modules/rtmixer { };
