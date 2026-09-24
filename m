From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] python3Packages.flask-smorest: init at 0.47.0
Date: Thu, 24 Sep 2026 10:48:25 +0000
Message-ID: <566475.patch.742b0efbbd4e@nixpkgs.nixlore.dev>
In-Reply-To: <566475@nixpkgs.nixlore.dev>
References: <566475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566475/commits/742b0efbbd4e3ed9f13889ab0fc63d04accb61bc
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://flask-smorest.readthedocs.io
---
 .../python-modules/flask-smorest/default.nix  | 54 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/development/python-modules/flask-smorest/default.nix

diff --git a/pkgs/development/python-modules/flask-smorest/default.nix b/pkgs/development/python-modules/flask-smorest/default.nix
new file mode 100644
index 000000000000..5bec510b46f0
--- /dev/null
+++ b/pkgs/development/python-modules/flask-smorest/default.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytestCheckHook,
+  flit-core,
+  apispec,
+  flask,
+  marshmallow,
+  pyyaml,
+  webargs,
+  werkzeug,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "flask-smorest";
+  version = "0.47.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "marshmallow-code";
+    repo = "flask-smorest";
+    tag = finalAttrs.version;
+    hash = "sha256-fznW4wVLjmGHXHciXES7SBU/ImuY8//8vpQIY9gUyv0=";
+  };
+
+  build-system = [
+    flit-core
+  ];
+
+  dependencies = [
+    apispec
+    flask
+    marshmallow
+    webargs
+    werkzeug
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pyyaml
+  ]
+  ++ flask.optional-dependencies.async;
+
+  pythonImportsCheck = [ "flask_smorest" ];
+
+  meta = {
+    description = "DB agnostic framework to build auto-documented REST APIs with Flask and marshmallow";
+    homepage = "https://flask-smorest.readthedocs.io";
+    changelog = "https://github.com/marshmallow-code/flask-smorest/blob/${finalAttrs.src.tag}/CHANGELOG.rst";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ anthonyroussel ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6afc3ccd7a79..791de73b1d51 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6373,6 +6373,8 @@ self: super: with self; {
 
   flask-simpleldap = callPackage ../development/python-modules/flask-simpleldap { };
 
+  flask-smorest = callPackage ../development/python-modules/flask-smorest { };
+
   flask-sock = callPackage ../development/python-modules/flask-sock { };
 
   flask-socketio = callPackage ../development/python-modules/flask-socketio { };
