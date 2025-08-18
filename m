From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.opaque: init at 1.0.1
Date: Mon, 18 Aug 2025 01:46:00 +0000
Message-ID: <434602.patch.a2ef3073a10e@nixpkgs.nixlore.dev>
In-Reply-To: <434602@nixpkgs.nixlore.dev>
References: <434602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434602/commits/a2ef3073a10ed1baca775c88630f441a9c437cf8
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../python-modules/opaque/default.nix         | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/opaque/default.nix

diff --git a/pkgs/development/python-modules/opaque/default.nix b/pkgs/development/python-modules/opaque/default.nix
new file mode 100644
index 000000000000..7c9996dcf2e1
--- /dev/null
+++ b/pkgs/development/python-modules/opaque/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  libopaque,
+  setuptools,
+  pysodium,
+  python,
+}:
+
+buildPythonPackage rec {
+  pname = "opaque";
+  pyproject = true;
+
+  inherit (libopaque)
+    version
+    src
+    ;
+
+  sourceRoot = "${src.name}/python";
+
+  postPatch =
+    let
+      soext = stdenv.hostPlatform.extensions.sharedLibrary;
+    in
+    ''
+      substituteInPlace ./opaque/__init__.py --replace-fail \
+        "ctypes.util.find_library('opaque') or ctypes.util.find_library('libopaque')" "'${lib.getLib libopaque}/lib/libopaque${soext}'"
+    '';
+
+  build-system = [ setuptools ];
+
+  dependencies = [ pysodium ];
+
+  pythonImportsCheck = [ "opaque" ];
+
+  checkPhase = ''
+    runHook preCheck
+
+    ${python.interpreter} test/simple.py
+
+    runHook postCheck
+  '';
+
+  meta = {
+    inherit (libopaque.meta)
+      description
+      homepage
+      license
+      teams
+      ;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 57f028e1f2fe..9ab9a5102c6c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10775,6 +10775,8 @@ self: super: with self; {
 
   oocsi = callPackage ../development/python-modules/oocsi { };
 
+  opaque = callPackage ../development/python-modules/opaque { };
+
   opcua-widgets = callPackage ../development/python-modules/opcua-widgets { };
 
   open-clip-torch = callPackage ../development/python-modules/open-clip-torch { };
