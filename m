From: "Steven Allen" <steven@stebalien.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.udapi: init at 0.5.2
Date: Tue, 07 Apr 2026 04:33:54 +0000
Message-ID: <507478.patch.e59b61c8cf12@nixpkgs.nixlore.dev>
In-Reply-To: <507478@nixpkgs.nixlore.dev>
References: <507478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507478/commits/e59b61c8cf12981c773b2efd072ae595d087c4f6
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/udapi/default.nix          | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/udapi/default.nix

diff --git a/pkgs/development/python-modules/udapi/default.nix b/pkgs/development/python-modules/udapi/default.nix
new file mode 100644
index 000000000000..51c7cfd08326
--- /dev/null
+++ b/pkgs/development/python-modules/udapi/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytestCheckHook,
+  setuptools,
+  # dependencies
+  colorama,
+  termcolor,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "udapi";
+  version = "0.5.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "udapi";
+    repo = "udapi-python";
+    tag = finalAttrs.version;
+    hash = "sha256-0h4nfd3QHdZNiT0VFBs6xJ/lpiNPzcJQmV60KoH0Nv0=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    colorama
+    termcolor
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+  pythonImportsCheck = [ "udapi" ];
+
+  meta = {
+    description = "Python framework for processing Universal Dependencies data";
+    homepage = "https://github.com/udapi/udapi-python";
+    license = lib.licenses.gpl3Plus;
+    changelog = "https://github.com/udapi/udapi-python/releases/tag/${finalAttrs.src.tag}";
+    maintainers = with lib.maintainers; [
+      Stebalien
+    ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8a21ae262dab..1e36f903a5fa 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20417,6 +20417,8 @@ self: super: with self; {
 
   ucsmsdk = callPackage ../development/python-modules/ucsmsdk { };
 
+  udapi = callPackage ../development/python-modules/udapi { };
+
   udatetime = callPackage ../development/python-modules/udatetime { };
 
   ueagle = callPackage ../development/python-modules/ueagle { };
