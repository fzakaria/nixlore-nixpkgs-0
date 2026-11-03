From: "Pamplemousse" <git@xaviermaso.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.copier-template-extensions: init at 0.3.4
Date: Tue, 03 Nov 2026 13:19:54 +0000
Message-ID: <582679.patch.916f1afdce90@nixpkgs.nixlore.dev>
In-Reply-To: <582679@nixpkgs.nixlore.dev>
References: <582679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582679/commits/916f1afdce907f85b38ebdf81ad65842f1bfa009
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../copier-template-extensions/default.nix    | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/copier-template-extensions/default.nix

diff --git a/pkgs/development/python-modules/copier-template-extensions/default.nix b/pkgs/development/python-modules/copier-template-extensions/default.nix
new file mode 100644
index 000000000000..b52f65dcef70
--- /dev/null
+++ b/pkgs/development/python-modules/copier-template-extensions/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pdm-backend,
+  copier,
+  nix-update-script,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "copier-template-extensions";
+  version = "0.3.4";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "copier-org";
+    repo = "copier-template-extensions";
+    tag = finalAttrs.version;
+    hash = "sha256-EiepLuCznF6eaZHRVbx5YqmqnRoTg5dzLR4GBVq3wUg=";
+  };
+
+  build-system = [
+    pdm-backend
+  ];
+
+  dependencies = [
+    copier
+  ];
+
+  pythonImportsCheck = [
+    "copier_template_extensions"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Special Jinja2 extension for Copier that allows to load extensions using file paths relative to the template root instead of Python dotted paths";
+    homepage = "https://github.com/copier-org/copier-template-extensions";
+    changelog = "https://github.com/copier-org/copier-template-extensions/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.isc;
+    maintainers = with lib.maintainers; [ pamplemousse ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 48c23b861ef1..be509abba148 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3731,6 +3731,10 @@ self: super: with self; {
 
   copier-template-tester = callPackage ../development/python-modules/copier-template-tester { };
 
+  copier-template-extensions =
+    callPackage ../development/python-modules/copier-template-extensions
+      { };
+
   copr = callPackage ../development/python-modules/copr { };
 
   copykitten = callPackage ../development/python-modules/copykitten { };
