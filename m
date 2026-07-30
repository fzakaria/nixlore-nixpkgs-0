From: "bdim" <i@bdim.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pywidevine: init at 1.9.0
Date: Thu, 30 Jul 2026 14:00:19 +0000
Message-ID: <547411.patch.9c3b10882e67@nixpkgs.nixlore.dev>
In-Reply-To: <547411@nixpkgs.nixlore.dev>
References: <547411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547411/commits/9c3b10882e6751f2ea0b27674992d156963ebd4e
X-GitHub-Login: bdim404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../construct-2.10-compatibility.patch        | 20 ++++++++
 .../python-modules/pywidevine/default.nix     | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 3 files changed, 75 insertions(+)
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
index 000000000000..1b8b459608fe
--- /dev/null
+++ b/pkgs/development/python-modules/pywidevine/default.nix
@@ -0,0 +1,51 @@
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
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pywidevine";
+  version = "1.9.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-Z0La9f15fFpIE+sTAO+zGB/83dDIxHjuKMfFNqoOUbI=";
+  };
+
+  patches = [
+    ./construct-2.10-compatibility.patch
+  ];
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    click
+    protobuf
+    pycryptodome
+    pymp4
+    pyyaml
+    requests
+    unidecode
+  ];
+
+  pythonImportsCheck = [ "pywidevine" ];
+
+  meta = {
+    description = "Python implementation of Google's Widevine CDM";
+    homepage = "https://github.com/devine-dl/pywidevine";
+    changelog = "https://github.com/devine-dl/pywidevine/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ bdim404 ];
+    mainProgram = "pywidevine";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index efb4b2362f3d..f04577f17ebc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17450,6 +17450,10 @@ self: super: with self; {
 
   pywfa = callPackage ../development/python-modules/pywfa { };
 
+  pywidevine = callPackage ../development/python-modules/pywidevine {
+    protobuf = protobuf6;
+  };
+
   pywikibot = callPackage ../development/python-modules/pywikibot { };
 
   pywilight = callPackage ../development/python-modules/pywilight { };
