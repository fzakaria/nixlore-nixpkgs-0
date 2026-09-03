From: "Jeremy Fleischman" <me@jfly.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.suntime: init at 1.4.0
Date: Thu, 03 Sep 2026 16:55:43 +0000
Message-ID: <559596.patch.bb440a6aefaa@nixpkgs.nixlore.dev>
In-Reply-To: <559596@nixpkgs.nixlore.dev>
References: <559596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559596/commits/bb440a6aefaa4995a6d67d4f0c4753c50f4c1e01
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generated with `nix-init -u https://github.com/SatAgro/suntime`. The
only changes I made were to correct the license, and add myself as a
maintainer.
---
 .../python-modules/suntime/default.nix        | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/suntime/default.nix

diff --git a/pkgs/development/python-modules/suntime/default.nix b/pkgs/development/python-modules/suntime/default.nix
new file mode 100644
index 000000000000..9eaa903e2503
--- /dev/null
+++ b/pkgs/development/python-modules/suntime/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  python-dateutil,
+  nix-update-script,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "suntime";
+  version = "1.4.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "SatAgro";
+    repo = "suntime";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-1YQyW6y1HIOmhEnsv+4svJPdfX6FRGMVjuudD5BdgOY=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    python-dateutil
+  ];
+
+  pythonImportsCheck = [
+    "suntime"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Simple sunset and sunrise time calculation python library";
+    homepage = "https://github.com/SatAgro/suntime";
+    changelog = "https://github.com/SatAgro/suntime/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.lgpl3Only;
+    maintainers = with lib.maintainers; [ jfly ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6d3a3fb79ae8..51d3cfa5a36e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20136,6 +20136,8 @@ self: super: with self; {
 
   sunpy = callPackage ../development/python-modules/sunpy { };
 
+  suntime = callPackage ../development/python-modules/suntime { };
+
   sunwatcher = callPackage ../development/python-modules/sunwatcher { };
 
   sunweg = callPackage ../development/python-modules/sunweg { };
