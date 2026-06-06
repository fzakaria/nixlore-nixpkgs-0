From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pnoise: init at 0.2.0
Date: Sat, 06 Jun 2026 13:43:46 +0000
Message-ID: <528799.patch.9885ab057538@nixpkgs.nixlore.dev>
In-Reply-To: <528799@nixpkgs.nixlore.dev>
References: <528799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528799/commits/9885ab0575387df1881bac8072ca8480af76046b
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pnoise/default.nix         | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/pnoise/default.nix

diff --git a/pkgs/development/python-modules/pnoise/default.nix b/pkgs/development/python-modules/pnoise/default.nix
new file mode 100644
index 000000000000..2c2a30389c42
--- /dev/null
+++ b/pkgs/development/python-modules/pnoise/default.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+
+  # dependencies
+  numpy,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pnoise";
+  version = "0.2.0";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-djgzENYCvMftI1XNM0+OvFuI5x1b/f7jLRuT05gZcs8=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    numpy
+  ];
+
+  meta = {
+    changelog = "https://github.com/plottertools/pnoise/blob/${finalAttrs.version}/CHANGELOG.md";
+    description = "Vectorized port of Processing noise() function";
+    homepage = "https://github.com/plottertools/pnoise";
+    license = lib.licenses.lgpl21;
+    maintainers = with lib.maintainers; [ kybe236 ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 666ab3010999..d0c02ba56a2e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12925,6 +12925,8 @@ self: super: with self; {
 
   pnglatex = callPackage ../development/python-modules/pnglatex { };
 
+  pnoise = callPackage ../development/python-modules/pnoise { };
+
   pocket = callPackage ../development/python-modules/pocket { };
 
   pocket-tts = callPackage ../development/python-modules/pocket-tts { };
