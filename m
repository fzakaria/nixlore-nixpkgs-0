From: "Damien Nguyen" <ngn.damien@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.marshmallow_3: init at 3.26.2
Date: Sat, 21 Nov 2026 22:14:48 +0000
Message-ID: <591502.patch.9e52f30bafc4@nixpkgs.nixlore.dev>
In-Reply-To: <591502@nixpkgs.nixlore.dev>
References: <591502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591502/commits/9e52f30bafc40c0ffd8b4fe5f0b498b81a49a4d4
X-GitHub-Login: Takishima
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Fable 5.2)
---
 .../python-modules/marshmallow/3.nix          | 65 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 67 insertions(+)
 create mode 100644 pkgs/development/python-modules/marshmallow/3.nix

diff --git a/pkgs/development/python-modules/marshmallow/3.nix b/pkgs/development/python-modules/marshmallow/3.nix
new file mode 100644
index 000000000000..3ea122c5f848
--- /dev/null
+++ b/pkgs/development/python-modules/marshmallow/3.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  nix-update-script,
+
+  # build-system
+  flit-core,
+
+  # dependencies
+  packaging,
+
+  # tests
+  pytestCheckHook,
+  simplejson,
+}:
+
+# Kept for packages that do not support marshmallow 4 yet, such as azure-ai-ml
+buildPythonPackage (finalAttrs: {
+  pname = "marshmallow";
+  version = "3.26.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "marshmallow-code";
+    repo = "marshmallow";
+    tag = finalAttrs.version;
+    hash = "sha256-ioe+aZHOW8r3wF3UknbTjAP0dEggd/NL9PTkPVQ46zM=";
+  };
+
+  build-system = [ flit-core ];
+
+  dependencies = [ packaging ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    simplejson
+  ];
+
+  disabledTests = [
+    # Expects an error message that Python 3.14 words differently
+    "test_from_timestamp_with_overflow_value"
+  ];
+
+  pythonImportsCheck = [ "marshmallow" ];
+
+  passthru = {
+    # The bulk updater would move this to marshmallow 4
+    skipBulkUpdate = true;
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex"
+        "^(3\\..*)$"
+      ];
+    };
+  };
+
+  meta = {
+    description = "Library for converting complex objects to and from simple Python datatypes";
+    homepage = "https://github.com/marshmallow-code/marshmallow";
+    changelog = "https://github.com/marshmallow-code/marshmallow/blob/${finalAttrs.version}/CHANGELOG.rst";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ takishima ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c13168922aaa..5d0f05fd00b2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10718,6 +10718,8 @@ self: super: with self; {
 
   marshmallow-sqlalchemy = callPackage ../development/python-modules/marshmallow-sqlalchemy { };
 
+  marshmallow_3 = callPackage ../development/python-modules/marshmallow/3.nix { };
+
   mashumaro = callPackage ../development/python-modules/mashumaro { };
 
   masky = callPackage ../development/python-modules/masky { };
