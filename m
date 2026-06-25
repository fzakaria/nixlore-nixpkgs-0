From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/32] python3Packages.scaleway: init at 2.11.0
Date: Thu, 25 Jun 2026 23:27:47 +0000
Message-ID: <535426.patch.1ff982dd2dfe@nixpkgs.nixlore.dev>
In-Reply-To: <535426@nixpkgs.nixlore.dev>
References: <535426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535426/commits/1ff982dd2dfedf0e86312339f5debb85e45e3e47
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Integrate Scaleway with your Python applications

https://github.com/scaleway/scaleway-sdk-python
---
 .../python-modules/scaleway/default.nix       | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/scaleway/default.nix

diff --git a/pkgs/development/python-modules/scaleway/default.nix b/pkgs/development/python-modules/scaleway/default.nix
new file mode 100644
index 000000000000..2d855b7ff6b9
--- /dev/null
+++ b/pkgs/development/python-modules/scaleway/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  nix-update-script,
+  poetry-core,
+  scaleway-core,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "scaleway";
+  version = "2.11.0";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "scaleway";
+    repo = "scaleway-sdk-python";
+    tag = finalAttrs.version;
+    hash = "sha256-v/dN0vLXr+vCobcrH9E6wXS61qMHsESHyL5BEpsJPkM=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/${finalAttrs.pname}";
+
+  build-system = [ poetry-core ];
+
+  dependencies = [ scaleway-core ];
+
+  # Tests require credentials
+  doCheck = false;
+
+  pythonImportsCheck = [ "scaleway" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Integrate Scaleway with your Python applications";
+    homepage = "https://github.com/scaleway/scaleway-sdk-python";
+    changelog = "https://github.com/scaleway/scaleway-sdk-python/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 97a43d047b4f..33955e74f2dc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17772,6 +17772,8 @@ self: super: with self; {
 
   scales = callPackage ../development/python-modules/scales { };
 
+  scaleway = callPackage ../development/python-modules/scaleway { };
+
   scaleway-core = callPackage ../development/python-modules/scaleway-core { };
 
   scalib = callPackage ../development/python-modules/scalib { };
