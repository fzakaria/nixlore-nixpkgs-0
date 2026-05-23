From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.gio-pyio: init at 0.0.6
Date: Sat, 23 May 2026 12:28:45 +0000
Message-ID: <523341.patch.3886615ddfcf@nixpkgs.nixlore.dev>
In-Reply-To: <523341@nixpkgs.nixlore.dev>
References: <523341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523341/commits/3886615ddfcf9a5198d566adf30917b165936c5f
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/gio-pyio/default.nix       | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/gio-pyio/default.nix

diff --git a/pkgs/development/python-modules/gio-pyio/default.nix b/pkgs/development/python-modules/gio-pyio/default.nix
new file mode 100644
index 000000000000..cadfdd590818
--- /dev/null
+++ b/pkgs/development/python-modules/gio-pyio/default.nix
@@ -0,0 +1,40 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  glib,
+  lib,
+  pygobject3,
+  pytestCheckHook,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "gio-pyio";
+  version = "0.0.6";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "cmkohnen";
+    repo = "gio-pyio";
+    tag = finalAttrs.version;
+    hash = "sha256-AwA2Yboa2P13/Ne4GtmBkX4x6Cq1J7SgufBOVZb1IMM=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ pygobject3 ];
+
+  pythonImportsCheck = [ "gio_pyio" ];
+
+  nativeCheckInputs = [
+    glib
+    pytestCheckHook
+  ];
+
+  meta = {
+    description = "Python like IO for gio";
+    homepage = "https://github.com/cmkohnen/gio-pyio";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ hythera ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 560585ddbb5c..89ed1d18f3e4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6815,6 +6815,8 @@ self: super: with self; {
 
   gin-config = callPackage ../development/python-modules/gin-config { };
 
+  gio-pyio = callPackage ../development/python-modules/gio-pyio { };
+
   gios = callPackage ../development/python-modules/gios { };
 
   gipc = callPackage ../development/python-modules/gipc { };
