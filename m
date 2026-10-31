From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] python3Packages.wtforms-htmx-components: init at 0.3.0
Date: Sat, 31 Oct 2026 18:52:24 +0000
Message-ID: <581494.patch.37bced077480@nixpkgs.nixlore.dev>
In-Reply-To: <581494@nixpkgs.nixlore.dev>
References: <581494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581494/commits/37bced0774806496a272385ea84635cedb8fbe46
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../wtforms-htmx-components/default.nix       | 61 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 63 insertions(+)
 create mode 100644 pkgs/development/python-modules/wtforms-htmx-components/default.nix

diff --git a/pkgs/development/python-modules/wtforms-htmx-components/default.nix b/pkgs/development/python-modules/wtforms-htmx-components/default.nix
new file mode 100644
index 000000000000..db6d548b5c37
--- /dev/null
+++ b/pkgs/development/python-modules/wtforms-htmx-components/default.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  uv-build,
+  wtforms_3_3,
+  wtforms-htmx,
+  pytestCheckHook,
+  flask,
+  nix-update-script,
+}:
+
+let
+  wtforms = wtforms_3_3;
+in
+buildPythonPackage (finalAttrs: {
+  pname = "wtforms-htmx-components";
+  version = "0.3.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "yaal-coop";
+    repo = "wtforms-htmx-components";
+    tag = finalAttrs.version;
+    hash = "sha256-1bPQpG8AFP5yNKubFNAHw+Y4kDxpPjFVZ+mA4XJyucc=";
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
+    wtforms-htmx
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    flask
+  ];
+
+  pythonImportsCheck = [
+    "wtforms_htmx_components"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Ready-made interactive WTForms fields built on wtforms-htmx";
+    homepage = "https://github.com/yaal-coop/wtforms-htmx-components";
+    changelog = "https://github.com/yaal-coop/wtforms-htmx-components/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ erictapen ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6a10200c491a..f69184608020 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -22989,6 +22989,8 @@ self: super: with self; {
 
   wtforms-htmx = callPackage ../development/python-modules/wtforms-htmx { };
 
+  wtforms-htmx-components = callPackage ../development/python-modules/wtforms-htmx-components { };
+
   wtforms-sqlalchemy = callPackage ../development/python-modules/wtforms-sqlalchemy { };
 
   wtforms_3_3 = callPackage ../development/python-modules/wtforms/3_3.nix { };
