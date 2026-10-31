From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] python3Packages.flask-wtforms-htmx: init at 0.1.0
Date: Sat, 31 Oct 2026 18:52:21 +0000
Message-ID: <581494.patch.9a2aab14abba@nixpkgs.nixlore.dev>
In-Reply-To: <581494@nixpkgs.nixlore.dev>
References: <581494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581494/commits/9a2aab14abba8ef551e0ba4385950aa93afc8924
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../flask-wtforms-htmx/default.nix            | 61 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 63 insertions(+)
 create mode 100644 pkgs/development/python-modules/flask-wtforms-htmx/default.nix

diff --git a/pkgs/development/python-modules/flask-wtforms-htmx/default.nix b/pkgs/development/python-modules/flask-wtforms-htmx/default.nix
new file mode 100644
index 000000000000..ad58e10d6ddf
--- /dev/null
+++ b/pkgs/development/python-modules/flask-wtforms-htmx/default.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  uv-build,
+  flask,
+  flask-wtf,
+  wtforms_3_3,
+  wtforms-htmx,
+  pytestCheckHook,
+  pytest-xdist,
+  nix-update-script,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "flask-wtforms-htmx";
+  version = "0.1.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "yaal-coop";
+    repo = "flask-wtforms-htmx";
+    tag = finalAttrs.version;
+    hash = "sha256-jxTNjmGkBDzYVNKXO7Y44wBfc8DHwgKg4FJ9kLvKE2Y=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'uv_build>=0.13.1,<0.14' 'uv_build'
+  '';
+
+  build-system = [
+    uv-build
+  ];
+
+  dependencies = [
+    flask
+    (flask-wtf.override { wtforms = wtforms_3_3; })
+    wtforms-htmx
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-xdist
+  ];
+
+  pythonImportsCheck = [
+    "flask_wtforms_htmx"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "A drop-in FlaskForm that brings wtforms-htmx to Flask-WTF";
+    homepage = "https://github.com/yaal-coop/flask-wtforms-htmx";
+    changelog = "https://github.com/yaal-coop/flask-wtforms-htmx/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ erictapen ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b9ca0ab1d53c..4a43dad844c7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6407,6 +6407,8 @@ self: super: with self; {
 
   flask-wtf = callPackage ../development/python-modules/flask-wtf { };
 
+  flask-wtforms-htmx = callPackage ../development/python-modules/flask-wtforms-htmx { };
+
   flask-xml-rpc-re = callPackage ../development/python-modules/flask-xml-rpc-re { };
 
   flatbencode = callPackage ../development/python-modules/flatbencode { };
