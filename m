From: "Benno Bielmeier" <nix@bbenno.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pretix.plugins.oidc: init at 2.3.1
Date: Wed, 17 Dec 2025 15:36:11 +0000
Message-ID: <471698.patch.8763509252e7@nixpkgs.nixlore.dev>
In-Reply-To: <471698@nixpkgs.nixlore.dev>
References: <471698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471698/commits/8763509252e7ce0e5efeeb3bcecc02b0c6270332
X-GitHub-Login: bbenno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/pretix/package.nix            |  1 +
 .../pr/pretix/plugins/oidc/package.nix        | 64 +++++++++++++++++++
 2 files changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/pr/pretix/plugins/oidc/package.nix

diff --git a/pkgs/by-name/pr/pretix/package.nix b/pkgs/by-name/pr/pretix/package.nix
index 2bf65ff43787..8dd70e36a988 100644
--- a/pkgs/by-name/pr/pretix/package.nix
+++ b/pkgs/by-name/pr/pretix/package.nix
@@ -156,6 +156,7 @@ python.pkgs.buildPythonApplication rec {
       cryptography
       css-inline
       defusedcsv
+      dictlib
       django
       django-bootstrap3
       django-compressor
diff --git a/pkgs/by-name/pr/pretix/plugins/oidc/package.nix b/pkgs/by-name/pr/pretix/plugins/oidc/package.nix
new file mode 100644
index 000000000000..6520e7f5f942
--- /dev/null
+++ b/pkgs/by-name/pr/pretix/plugins/oidc/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  pretix-plugin-build,
+  setuptools,
+
+  # dependencies
+  dictlib,
+  oic,
+
+  # tests
+  django-scopes,
+  pretix,
+  pytest-django,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "pretix-oidc";
+  version = "2.3.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "thegcat";
+    repo = "pretix-oidc";
+    tag = "v${version}";
+    hash = "sha256-qG2N9KGizAe8C1hQV1kgLAPhg64PgVNtiazeeOlPzCI=";
+  };
+
+  build-system = [
+    pretix-plugin-build
+    setuptools
+  ];
+
+  dependencies = [
+    "dictlib"
+    "oic"
+  ];
+
+  pythonImportsCheck = [
+    "pretix_oidc"
+  ];
+
+  nativeCheckInputs = [
+    django-scopes
+    pretix
+    pytest-django
+    pytestCheckHook
+  ];
+
+  preCheck = ''
+    export DJANGO_SETTINGS_MODULE=pretix.testutils.settings
+  '';
+
+  meta = {
+    description = "OIDC authentication plugin for Pretix";
+    homepage = "https://github.com/thegcat/pretix-oidc";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ bbenno ];
+  };
+}
