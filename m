From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.oru: init at 0.2.3
Date: Mon, 18 Aug 2025 05:30:21 +0000
Message-ID: <434640.patch.a8fd68487459@nixpkgs.nixlore.dev>
In-Reply-To: <434640@nixpkgs.nixlore.dev>
References: <434640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434640/commits/a8fd68487459c647712cce20f52f262da453eb0b
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/oru/default.nix            | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/oru/default.nix

diff --git a/pkgs/development/python-modules/oru/default.nix b/pkgs/development/python-modules/oru/default.nix
new file mode 100644
index 000000000000..e655ea33481b
--- /dev/null
+++ b/pkgs/development/python-modules/oru/default.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  pyotp,
+  pyppeteer,
+  requests,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "oru";
+  version = "0.2.3";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-wLD1v98Ez5rexQEvtR7XBiY40I8Lb2X9WzU9kcE5iVY=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    pyotp
+    pyppeteer
+    requests
+  ];
+
+  doCheck = false;
+
+  pythonImportsCheck = [ "oru" ];
+
+  meta = {
+    description = "Python client for Orange and Rockland Utility smart energy meters";
+    homepage = "https://github.com/bvlaicu/oru";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 897ed22dd676..572bda252a64 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11084,6 +11084,8 @@ self: super: with self; {
 
   ortools = (toPythonModule (pkgs.or-tools.override { python3 = self.python; })).python;
 
+  oru = callPackage ../development/python-modules/oru { };
+
   orvibo = callPackage ../development/python-modules/orvibo { };
 
   oryx = callPackage ../development/python-modules/oryx { };
