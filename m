From: "Bryan Honof" <bryanhonof@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] python3Packages.marshmallow_3: init at 3.26.2
Date: Thu, 08 Oct 2026 13:02:04 +0000
Message-ID: <571719.patch.7b35a4af0555@nixpkgs.nixlore.dev>
In-Reply-To: <571719@nixpkgs.nixlore.dev>
References: <571719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571719/commits/7b35a4af0555d8bb0c1e3869e7a8f076f5415564
X-GitHub-Login: bryanhonof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some consumers (azure-ai-ml, platformio) still pin marshmallow<4 and
rely on APIs removed in 4.x (Schema.context, marshmallow.utils
helpers), so keep the last 3.x release around for them.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../python-modules/marshmallow/3.nix          | 55 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/python-modules/marshmallow/3.nix

diff --git a/pkgs/development/python-modules/marshmallow/3.nix b/pkgs/development/python-modules/marshmallow/3.nix
new file mode 100644
index 000000000000..f7e139bfac23
--- /dev/null
+++ b/pkgs/development/python-modules/marshmallow/3.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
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
+buildPythonPackage (finalAttrs: {
+  pname = "marshmallow";
+  # nixpkgs-update: no auto update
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
+    # 'year must be in 1..9999, not 292278994' instead of 'out of range'
+    "test_from_timestamp_with_overflow_value"
+  ];
+
+  pythonImportsCheck = [ "marshmallow" ];
+
+  passthru.skipBulkUpdate = true;
+
+  meta = {
+    description = "Library for converting complex objects to and from simple Python datatypes";
+    homepage = "https://github.com/marshmallow-code/marshmallow";
+    changelog = "https://github.com/marshmallow-code/marshmallow/blob/${finalAttrs.src.tag}/CHANGELOG.rst";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ bryanhonof ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 46aabeeefd87..b3e7e30d9ce7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10575,6 +10575,8 @@ self: super: with self; {
 
   marshmallow-sqlalchemy = callPackage ../development/python-modules/marshmallow-sqlalchemy { };
 
+  marshmallow_3 = callPackage ../development/python-modules/marshmallow/3.nix { };
+
   mashumaro = callPackage ../development/python-modules/mashumaro { };
 
   masky = callPackage ../development/python-modules/masky { };
