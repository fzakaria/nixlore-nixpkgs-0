From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] python3Packages.wtforms-htmx: init at 0.1.3
Date: Sat, 31 Oct 2026 18:52:22 +0000
Message-ID: <581494.patch.b82e8402dc87@nixpkgs.nixlore.dev>
In-Reply-To: <581494@nixpkgs.nixlore.dev>
References: <581494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581494/commits/b82e8402dc875731605700400dca7c4d2770c7e9
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/wtforms-htmx/default.nix   | 61 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 63 insertions(+)
 create mode 100644 pkgs/development/python-modules/wtforms-htmx/default.nix

diff --git a/pkgs/development/python-modules/wtforms-htmx/default.nix b/pkgs/development/python-modules/wtforms-htmx/default.nix
new file mode 100644
index 000000000000..bda89c539d6a
--- /dev/null
+++ b/pkgs/development/python-modules/wtforms-htmx/default.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  uv-build,
+  wtforms_3_3,
+  nix-update-script,
+  pytestCheckHook,
+  pytest-xdist,
+  flask,
+}:
+
+let
+  wtforms = wtforms_3_3;
+in
+buildPythonPackage (finalAttrs: {
+  pname = "wtforms-htmx";
+  version = "0.1.3";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "yaal-coop";
+    repo = "wtforms-htmx";
+    tag = finalAttrs.version;
+    hash = "sha256-c5xgkMHDoP61MhfStBHqBAyi4W6AKy31in2RHK8LeXQ=";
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
+    wtforms
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-xdist
+    flask
+  ];
+
+  pythonImportsCheck = [
+    "wtforms_htmx"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Interactive WTForms forms with no hand-written JavaScript, powered by htmx and dark magic";
+    homepage = "https://github.com/yaal-coop/wtforms-htmx";
+    changelog = "https://github.com/yaal-coop/wtforms-htmx/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ erictapen ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4a43dad844c7..9b8bfb7ab135 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -22987,6 +22987,8 @@ self: super: with self; {
 
   wtforms-bootstrap5 = callPackage ../development/python-modules/wtforms-bootstrap5 { };
 
+  wtforms-htmx = callPackage ../development/python-modules/wtforms-htmx { };
+
   wtforms-sqlalchemy = callPackage ../development/python-modules/wtforms-sqlalchemy { };
 
   wunsen = callPackage ../development/python-modules/wunsen { };
