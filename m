From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.aiolibrenms: init at 0.0.3
Date: Sat, 05 Sep 2026 02:34:45 +0000
Message-ID: <560090.patch.7073bf3ce7bf@nixpkgs.nixlore.dev>
In-Reply-To: <560090@nixpkgs.nixlore.dev>
References: <560090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560090/commits/7073bf3ce7bf6bd92be15269e21870df0555bda7
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aiolibrenms/default.nix    | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/aiolibrenms/default.nix

diff --git a/pkgs/development/python-modules/aiolibrenms/default.nix b/pkgs/development/python-modules/aiolibrenms/default.nix
new file mode 100644
index 000000000000..f535b451690a
--- /dev/null
+++ b/pkgs/development/python-modules/aiolibrenms/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  aiohttp,
+  aiointercept,
+  buildPythonPackage,
+  fetchFromGitHub,
+  mashumaro,
+  pytest-asyncio,
+  pytestCheckHook,
+  setuptools,
+  syrupy,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "aiolibrenms";
+  version = "0.0.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "mib1185";
+    repo = "aiolibrenms";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-mfOLB2br4RZHl4ky1vZDcSmh6szzDKvnGawHMpxWihg=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    aiohttp
+    mashumaro
+  ];
+
+  nativeCheckInputs = [
+    aiointercept
+    pytest-asyncio
+    pytestCheckHook
+    syrupy
+  ];
+
+  pythonImportsCheck = [ "aiolibrenms" ];
+
+  meta = {
+    description = "Asynchronous library to fetch data from a LibreNMS instance";
+    homepage = "https://github.com/mib1185/aiolibrenms";
+    changelog = "https://github.com/mib1185/aiolibrenms/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 085921e791cd..e7c20185cfe5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -402,6 +402,8 @@ self: super: with self; {
 
   aiokem = callPackage ../development/python-modules/aiokem { };
 
+  aiolibrenms = callPackage ../development/python-modules/aiolibrenms { };
+
   aiolichess = callPackage ../development/python-modules/aiolichess { };
 
   aiolifx = callPackage ../development/python-modules/aiolifx { };
