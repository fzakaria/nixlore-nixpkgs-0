From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] python3Packages.diskcache-community: init at 5.8.5
Date: Fri, 20 Nov 2026 13:52:03 +0000
Message-ID: <590869.patch.56af29b8b704@nixpkgs.nixlore.dev>
In-Reply-To: <590869@nixpkgs.nixlore.dev>
References: <590869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590869/commits/56af29b8b70481b1f022dcbf624d697d855ec09e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disk and file backed persistent cache

https://github.com/secondwindoss/diskcache-community
---
 .../diskcache-community/default.nix           | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/diskcache-community/default.nix

diff --git a/pkgs/development/python-modules/diskcache-community/default.nix b/pkgs/development/python-modules/diskcache-community/default.nix
new file mode 100644
index 000000000000..f251ed06a015
--- /dev/null
+++ b/pkgs/development/python-modules/diskcache-community/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  nix-update-script,
+  pytest-cov-stub,
+  pytest-django,
+  pytest-xdist,
+  pytestCheckHook,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "diskcache-community";
+  version = "5.8.5";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "secondwindoss";
+    repo = "diskcache-community";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-MTSCyGPmt4UFuvgdz01ECLcwtuUwv8yXiA4o4piaLGc=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [
+    pytest-cov-stub
+    pytest-django
+    pytest-xdist
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "diskcache_community" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Disk and file backed persistent cache";
+    homepage = "https://github.com/secondwindoss/diskcache-community";
+    changelog = "https://github.com/secondwindoss/diskcache-community/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c13168922aaa..a9186bf2d873 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4512,6 +4512,8 @@ self: super: with self; {
 
   diskcache = callPackage ../development/python-modules/diskcache { };
 
+  diskcache-community = callPackage ../development/python-modules/diskcache-community { };
+
   diskcache-stubs = callPackage ../development/python-modules/diskcache-stubs { };
 
   disnake = callPackage ../development/python-modules/disnake { };
