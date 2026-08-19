From: "marin" <git+jj@mar.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ib-async: init at 2.1.0
Date: Wed, 19 Aug 2026 21:28:38 +0000
Message-ID: <554478.patch.7dfd6f925c99@nixpkgs.nixlore.dev>
In-Reply-To: <554478@nixpkgs.nixlore.dev>
References: <554478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554478/commits/7dfd6f925c994cebfb387cdea4d9798034ff71a2
X-GitHub-Login: supermarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aeventkit/default.nix      | 34 +++++++++++++++
 .../python-modules/ib-async/default.nix       | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 3 files changed, 79 insertions(+)
 create mode 100644 pkgs/development/python-modules/aeventkit/default.nix
 create mode 100644 pkgs/development/python-modules/ib-async/default.nix

diff --git a/pkgs/development/python-modules/aeventkit/default.nix b/pkgs/development/python-modules/aeventkit/default.nix
new file mode 100644
index 000000000000..3de949c2c2cd
--- /dev/null
+++ b/pkgs/development/python-modules/aeventkit/default.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  numpy,
+  poetry-core,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "aeventkit";
+  version = "2.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ib-api-reloaded";
+    repo = "eventkit";
+    tag = "v${finalAttrs.version}";
+    sha256 = "sha256-0u7yeW2C27XqMPakcKZdXwg/F50vyLb6LX/JDLOkqHg=";
+  };
+
+  build-system = [ poetry-core ];
+  dependencies = [
+    numpy
+  ];
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  meta = {
+    description = "Python sync/async framework for Interactive Brokers API";
+    maintainers = [ lib.maintainers.supermarin ];
+    homepage = "https://github.com/ib-api-reloaded/eventkit";
+    license = lib.licenses.bsd2;
+  };
+})
diff --git a/pkgs/development/python-modules/ib-async/default.nix b/pkgs/development/python-modules/ib-async/default.nix
new file mode 100644
index 000000000000..7e61158c3823
--- /dev/null
+++ b/pkgs/development/python-modules/ib-async/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  aeventkit,
+  nest-asyncio,
+  pandas,
+  poetry-core,
+  pytestCheckHook,
+  tzdata,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "ib_async";
+  version = "2.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ib-api-reloaded";
+    repo = "ib_async";
+    rev = "ab629f34c1823ea4c1542f32f07377208a86bdfd";
+    sha256 = "sha256-B4XC122EWjs9+nc8dgk9VanQyN0L8jR/cV2Bp74yPE4=";
+  };
+
+  build-system = [ poetry-core ];
+  dependencies = [
+    aeventkit
+    nest-asyncio
+    tzdata
+  ];
+  pythonRelaxDeps = [ "tzdata" ];
+  nativeCheckInputs = [
+    pytestCheckHook
+    pandas
+  ];
+  meta = {
+    description = "Python sync/async framework for Interactive Brokers API";
+    homepage = "https://github.com/ib-api-reloaded/ib_async";
+    license = lib.licenses.bsd2;
+    maintainers = [ lib.maintainers.supermarin ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3dd9a28f77e1..6f17f14373d5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -132,6 +132,8 @@ self: super: with self; {
 
   aetcd = callPackage ../development/python-modules/aetcd { };
 
+  aeventkit = callPackage ../development/python-modules/aeventkit { };
+
   afdko = callPackage ../development/python-modules/afdko { };
 
   affine = callPackage ../development/python-modules/affine { };
@@ -8134,6 +8136,8 @@ self: super: with self; {
 
   iaqualink = callPackage ../development/python-modules/iaqualink { };
 
+  ib_async = callPackage ../development/python-modules/ib-async { };
+
   ibeacon-ble = callPackage ../development/python-modules/ibeacon-ble { };
 
   ibind = callPackage ../development/python-modules/ibind { };
