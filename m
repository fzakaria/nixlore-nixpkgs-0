From: "bdim" <i@bdim.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] pywidevine: init at 1.9.0
Date: Mon, 11 Aug 2025 17:04:50 +0000
Message-ID: <432872.patch.b8e9157fafa4@nixpkgs.nixlore.dev>
In-Reply-To: <432872@nixpkgs.nixlore.dev>
References: <432872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432872/commits/b8e9157fafa48fdaa85e8728009bd01a3c1a4442
X-GitHub-Login: bdim404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../construct-2.10-compatibility.patch        | 20 +++++++
 .../python-modules/pywidevine/default.nix     | 57 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 79 insertions(+)
 create mode 100644 pkgs/development/python-modules/pywidevine/construct-2.10-compatibility.patch
 create mode 100644 pkgs/development/python-modules/pywidevine/default.nix

diff --git a/pkgs/development/python-modules/pywidevine/construct-2.10-compatibility.patch b/pkgs/development/python-modules/pywidevine/construct-2.10-compatibility.patch
new file mode 100644
index 000000000000..dc83e11ae27c
--- /dev/null
+++ b/pkgs/development/python-modules/pywidevine/construct-2.10-compatibility.patch
@@ -0,0 +1,20 @@
+--- a/pywidevine/device.py
++++ b/pywidevine/device.py
+@@ -33,7 +33,7 @@ class _Structures:
+     # - Removed vmp and vmp_len as it should already be within the Client ID
+     v2 = Struct(
+         "signature" / magic,
+-        "version" / Const(Int8ub, 2),
++        "version" / Const(2, Int8ub),
+         "type_" / CEnum(
+             Int8ub,
+             **{t.name: t.value for t in DeviceTypes}
+@@ -50,7 +50,7 @@ class _Structures:
+     # - Removed system_id as it can be retrieved from the Client ID's DRM Certificate
+     v1 = Struct(
+         "signature" / magic,
+-        "version" / Const(Int8ub, 1),
++        "version" / Const(1, Int8ub),
+         "type_" / CEnum(
+             Int8ub,
+             **{t.name: t.value for t in DeviceTypes}
diff --git a/pkgs/development/python-modules/pywidevine/default.nix b/pkgs/development/python-modules/pywidevine/default.nix
new file mode 100644
index 000000000000..3f38f2b5818a
--- /dev/null
+++ b/pkgs/development/python-modules/pywidevine/default.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  poetry-core,
+  pycryptodome,
+  protobuf,
+  requests,
+  pyyaml,
+  unidecode,
+  click,
+  pymp4,
+  construct,
+}:
+
+buildPythonPackage rec {
+  pname = "pywidevine";
+  version = "1.9.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-Z0La9f15fFpIE+sTAO+zGB/83dDIxHjuKMfFNqoOUbI=";
+  };
+
+  patches = [
+    ./construct-2.10-compatibility.patch
+  ];
+
+  pythonRelaxDeps = [ "protobuf" ];
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    click
+    construct
+    protobuf
+    pycryptodome
+    pymp4
+    pyyaml
+    requests
+    unidecode
+  ];
+
+  doCheck = false;
+
+  pythonImportsCheck = [ "pywidevine" ];
+
+  meta = {
+    description = "Python implementation of Google's Widevine CDM";
+    homepage = "https://github.com/devine-dl/pywidevine";
+    changelog = "https://github.com/devine-dl/pywidevine/blob/v${version}/CHANGELOG.md";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ bdim404 ];
+    mainProgram = "pywidevine";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4672ed8ce10e..34f5b3f1dfa9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17121,6 +17121,8 @@ self: super: with self; {
 
   pywfa = callPackage ../development/python-modules/pywfa { };
 
+  pywidevine = callPackage ../development/python-modules/pywidevine { };
+
   pywikibot = callPackage ../development/python-modules/pywikibot { };
 
   pywilight = callPackage ../development/python-modules/pywilight { };
