From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3Packages.aiosendspin-mpris: init at 2.1.1
Date: Mon, 13 Apr 2026 00:27:02 +0000
Message-ID: <509421.patch.23913554831d@nixpkgs.nixlore.dev>
In-Reply-To: <509421@nixpkgs.nixlore.dev>
References: <509421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509421/commits/23913554831db4a66b3d70e15412d798b77544d1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

MPRIS integration for aiosendspin

https://github.com/abmantis/aiosendspin-mpris
---
 .../aiosendspin-mpris/default.nix             | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/aiosendspin-mpris/default.nix

diff --git a/pkgs/development/python-modules/aiosendspin-mpris/default.nix b/pkgs/development/python-modules/aiosendspin-mpris/default.nix
new file mode 100644
index 000000000000..e8cd12ebc0f2
--- /dev/null
+++ b/pkgs/development/python-modules/aiosendspin-mpris/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  aiosendspin,
+  buildPythonPackage,
+  fetchFromGitHub,
+  mpris-api,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "aiosendspin-mpris";
+  version = "2.1.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "abmantis";
+    repo = "aiosendspin-mpris";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-hOF6rTm0pppk+J7tTVaLDK5C1ofGXz1YU6RVGm92geQ=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    aiosendspin
+    mpris-api
+  ];
+
+  pythonImportsCheck = [ "aiosendspin_mpris" ];
+
+  # Module has no tests
+  doCheck = false;
+
+  meta = {
+    description = "MPRIS integration for aiosendspin";
+    homepage = "https://github.com/abmantis/aiosendspin-mpris";
+    changelog = "https://github.com/abmantis/aiosendspin-mpris/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a2ff5fda1631..636462beadb6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -510,6 +510,8 @@ self: super: with self; {
 
   aiosendspin = callPackage ../development/python-modules/aiosendspin { };
 
+  aiosendspin-mpris = callPackage ../development/python-modules/aiosendspin-mpris { };
+
   aioserial = callPackage ../development/python-modules/aioserial { };
 
   aioshelly = callPackage ../development/python-modules/aioshelly { };
