From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] flask-debugtoolbar: init at 0.16.0
Date: Sat, 02 May 2026 16:41:32 +0000
Message-ID: <515907.patch.157455adcfaf@nixpkgs.nixlore.dev>
In-Reply-To: <515907@nixpkgs.nixlore.dev>
References: <515907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515907/commits/157455adcfaf79855f92bc5dcd4006f4cef252dc
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (gpt-6-luna)
---
 .../flask-debugtoolbar/default.nix            | 56 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  1 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/python-modules/flask-debugtoolbar/default.nix

diff --git a/pkgs/development/python-modules/flask-debugtoolbar/default.nix b/pkgs/development/python-modules/flask-debugtoolbar/default.nix
new file mode 100644
index 000000000000..69d89b019c02
--- /dev/null
+++ b/pkgs/development/python-modules/flask-debugtoolbar/default.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  flit-core,
+  flask,
+  flask-sqlalchemy,
+  blinker,
+  itsdangerous,
+  pytestCheckHook,
+  pygments,
+  werkzeug,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "flask-debugtoolbar";
+  version = "0.16.0";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "pallets-eco";
+    repo = "flask-debugtoolbar";
+    tag = finalAttrs.version;
+    hash = "sha256-qpVRMZPPegCsj9Rmo3tfNMlJAmPnaVTzGbqn1R0h3a4=";
+  };
+
+  build-system = [
+    flit-core
+  ];
+
+  dependencies = [
+    flask
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    flask-sqlalchemy
+    pygments
+  ];
+
+  pythonImportsCheck = [ "flask_debugtoolbar" ];
+
+  meta = {
+    description = "Toolbar overlay for debugging Flask applications";
+    longDescription = ''
+      The Flask Debug Toolbar is an extension for Flask that adds a debugging toolbar to your app.
+      It intercepts database queries, request properties, and other details.
+    '';
+    homepage = "https://flask-debugtoolbar.readthedocs.io/";
+    changelog = "https://github.com/pallets-eco/flask-debugtoolbar/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ philocalyst ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 86d0041b3fef..ffe8094d182c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6266,6 +6266,7 @@ self: super: with self; {
 
   flask-cors = callPackage ../development/python-modules/flask-cors { };
 
+  flask-debugtoolbar = callPackage ../development/python-modules/flask-debugtoolbar { };
   flask-dance = callPackage ../development/python-modules/flask-dance { };
 
   flask-dramatiq = callPackage ../development/python-modules/flask-dramatiq { };
