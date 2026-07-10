From: =?utf-8?q?Jean-Fran=C3=A7ois_Roche?= <jfroche@pyxel.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.marshmallow_3: init at 3.26.1
Date: Fri, 10 Jul 2026 15:05:18 +0000
Message-ID: <540390.patch.bf223cee514b@nixpkgs.nixlore.dev>
In-Reply-To: <540390@nixpkgs.nixlore.dev>
References: <540390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540390/commits/bf223cee514bc0581265867d5d9fa55595a3042e
X-GitHub-Login: jfroche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A legacy 3.x release kept for packages that rely on marshmallow 3.x only
APIs (e.g. `FieldInstanceResolutionError`, `from_iso_datetime`) which were
removed in marshmallow 4.x. Do not update to 4.x here.

Assisted-by: Claude Code Opus 4.8
---
 .../python-modules/marshmallow_3/default.nix  | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/marshmallow_3/default.nix

diff --git a/pkgs/development/python-modules/marshmallow_3/default.nix b/pkgs/development/python-modules/marshmallow_3/default.nix
new file mode 100644
index 000000000000..9c10d9b1163f
--- /dev/null
+++ b/pkgs/development/python-modules/marshmallow_3/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+
+  # build-system
+  flit-core,
+
+  # tests
+  pytestCheckHook,
+  pytz,
+  simplejson,
+}:
+
+buildPythonPackage rec {
+  pname = "marshmallow";
+  # nixpkgs-update: no auto update
+  version = "3.26.1";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-5tiv+2y2HTnSZAIJbcCu4S1aJtSQoSHxGNLoHcBxncY=";
+  };
+
+  build-system = [ flit-core ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytz
+    simplejson
+  ];
+
+  disabledTests = [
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
+    changelog = "https://github.com/marshmallow-code/marshmallow/blob/${version}/CHANGELOG.rst";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jfroche ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e3604c024a57..8efd536b23c8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10110,6 +10110,8 @@ self: super: with self; {
 
   marshmallow-sqlalchemy = callPackage ../development/python-modules/marshmallow-sqlalchemy { };
 
+  marshmallow_3 = callPackage ../development/python-modules/marshmallow_3 { };
+
   mashumaro = callPackage ../development/python-modules/mashumaro { };
 
   masky = callPackage ../development/python-modules/masky { };
