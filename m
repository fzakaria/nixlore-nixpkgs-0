From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python3Packages.mpris-api: init at 1.3.0
Date: Mon, 13 Apr 2026 00:27:01 +0000
Message-ID: <509421.patch.21466e775f54@nixpkgs.nixlore.dev>
In-Reply-To: <509421@nixpkgs.nixlore.dev>
References: <509421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509421/commits/21466e775f54bd13b5a855f16c750ea9275fda86
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mpris-api/default.nix      | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/mpris-api/default.nix

diff --git a/pkgs/development/python-modules/mpris-api/default.nix b/pkgs/development/python-modules/mpris-api/default.nix
new file mode 100644
index 000000000000..6616cc8130d0
--- /dev/null
+++ b/pkgs/development/python-modules/mpris-api/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildPythonPackage,
+  dbus-next,
+  fetchFromBitbucket,
+  pytestCheckHook,
+  setuptools,
+  tunit,
+  unidecode,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "mpris-api";
+  version = "1.3.0";
+  pyproject = true;
+
+  src = fetchFromBitbucket {
+    owner = "massultidev";
+    repo = "mpris-api";
+    tag = finalAttrs.version;
+    hash = "sha256-tr1McOBGTKUVLFToFmb6j8NUzl5bCH8XsNgzZT9Jv7s=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    dbus-next
+    unidecode
+    tunit
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "mpris_api" ];
+
+  meta = {
+    description = "Module provides an implementation of MPRIS DBus interface";
+    homepage = "https://bitbucket.org/massultidev/mpris-api/src/master/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 758ca1db74b2..a2ff5fda1631 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10274,6 +10274,8 @@ self: super: with self; {
 
   mpmath = callPackage ../development/python-modules/mpmath { };
 
+  mpris-api = callPackage ../development/python-modules/mpris-api { };
+
   mprisify = callPackage ../development/python-modules/mprisify { };
 
   mpv = callPackage ../development/python-modules/mpv { inherit (pkgs) mpv; };
