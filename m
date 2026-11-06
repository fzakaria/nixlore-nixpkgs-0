From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] python3Packages.pygbl: init at 1.2.0
Date: Fri, 06 Nov 2026 01:23:32 +0000
Message-ID: <583840.patch.71ca608b5d3b@nixpkgs.nixlore.dev>
In-Reply-To: <583840@nixpkgs.nixlore.dev>
References: <583840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583840/commits/71ca608b5d3b7c21714f21aaff95b2b41d41bc28
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pygbl/default.nix          | 57 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/development/python-modules/pygbl/default.nix

diff --git a/pkgs/development/python-modules/pygbl/default.nix b/pkgs/development/python-modules/pygbl/default.nix
new file mode 100644
index 000000000000..e342688b4f04
--- /dev/null
+++ b/pkgs/development/python-modules/pygbl/default.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  buildPythonPackage,
+  cryptography,
+  fetchFromGitHub,
+  lz4,
+  pyelftools,
+  pyprojectVersionPatchHook,
+  pytestCheckHook,
+  setuptools,
+  setuptools-scm,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pygbl";
+  version = "1.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "zigpy";
+    repo = "pygbl";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-FjtO0J8syPi3KWmumpKrG191mtkFw6dCdlAvRqzuQQI=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  nativeBuildInputs = [
+    pyprojectVersionPatchHook
+  ];
+
+  dependencies = [
+    pyelftools
+  ];
+
+  optional-dependencies = lib.fix (self: {
+    crypto = [ cryptography ];
+    lz4 = [ lz4 ];
+    all = self.crypto ++ self.lz4;
+  });
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ]
+  ++ finalAttrs.passthru.optional-dependencies.all;
+
+  meta = {
+    changelog = "https://github.com/zigpy/pygbl/releases/tag/${finalAttrs.src.tag}";
+    description = "Parser for Silicon Labs GBL and EBL firmware images";
+    homepage = "https://github.com/zigpy/pygbl";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ SuperSandro2000 ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 13c9287f5137..fe4135347c4f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15234,6 +15234,8 @@ self: super: with self; {
 
   pygatt = callPackage ../development/python-modules/pygatt { };
 
+  pygbl = callPackage ../development/python-modules/pygbl { };
+
   pygccxml = callPackage ../development/python-modules/pygccxml { };
 
   pygdbmi = callPackage ../development/python-modules/pygdbmi { };
