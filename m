From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pyequihash: init at 1.0.10
Date: Tue, 12 Aug 2025 03:27:19 +0000
Message-ID: <432985.patch.2fca0f4f91ce@nixpkgs.nixlore.dev>
In-Reply-To: <432985@nixpkgs.nixlore.dev>
References: <432985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432985/commits/2fca0f4f91cef96dcd53772f8366d88d9fe66c39
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../python-modules/pyequihash/default.nix     | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyequihash/default.nix

diff --git a/pkgs/development/python-modules/pyequihash/default.nix b/pkgs/development/python-modules/pyequihash/default.nix
new file mode 100644
index 000000000000..54b033d2b89e
--- /dev/null
+++ b/pkgs/development/python-modules/pyequihash/default.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  equihash,
+  setuptools,
+  python,
+}:
+
+buildPythonPackage rec {
+  pname = "pyequihash";
+  pyproject = true;
+
+  inherit (equihash)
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
+      substituteInPlace ./equihash/__init__.py --replace-fail \
+        "ctypes.util.find_library('equihash') or ctypes.util.find_library('libequihash')" "'${lib.getLib equihash}/lib/libequihash${soext}'"
+    '';
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "equihash" ];
+
+  checkPhase = ''
+    runHook preCheck
+
+    ${python.interpreter} test.py
+
+    runHook postCheck
+  '';
+
+  meta = {
+    inherit (equihash.meta)
+      description
+      homepage
+      license
+      teams
+      ;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 19828a5367b9..63f34f2743bf 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12777,6 +12777,8 @@ self: super: with self; {
 
   pyepsg = callPackage ../development/python-modules/pyepsg { };
 
+  pyequihash = callPackage ../development/python-modules/pyequihash { };
+
   pyerfa = callPackage ../development/python-modules/pyerfa { };
 
   pyeverlights = callPackage ../development/python-modules/pyeverlights { };
