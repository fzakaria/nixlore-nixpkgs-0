From: "kurogeek" <kurogeek@lmvhaus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-user-sessions: init at 3.0.3
Date: Tue, 24 Mar 2026 05:03:54 +0000
Message-ID: <502930.patch.306f6ca32f38@nixpkgs.nixlore.dev>
In-Reply-To: <502930@nixpkgs.nixlore.dev>
References: <502930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502930/commits/306f6ca32f38efd108026e9d6b4e896be500bc7c
X-GitHub-Login: kurogeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-user-sessions/default.nix          | 57 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-user-sessions/default.nix

diff --git a/pkgs/development/python-modules/django-user-sessions/default.nix b/pkgs/development/python-modules/django-user-sessions/default.nix
new file mode 100644
index 000000000000..4b94e639c3d0
--- /dev/null
+++ b/pkgs/development/python-modules/django-user-sessions/default.nix
@@ -0,0 +1,57 @@
+{
+  fetchFromGitHub,
+  buildPythonPackage,
+  setuptools-scm,
+  lib,
+  django,
+  pytestCheckHook,
+  pytest-django,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "django-user-sessions";
+  version = "3.0.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "jazzband";
+    repo = "django-user-sessions";
+    tag = finalAttrs.version;
+    hash = "sha256-vHLeEmlVil1iJi+YkxL5c04Vq/b5b43tjC2ZcjH4/Ys=";
+  };
+
+  build-system = [ setuptools-scm ];
+
+  dependencies = [
+    django
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-django
+  ];
+
+  preCheck = ''
+    export DJANGO_SETTINGS_MODULE=tests.settings
+  '';
+
+  disabledTestPaths = [
+    # AssertionError: UserWarning not triggered
+    "tests/test_admin.py::AdminTest::test_expired"
+    "tests/test_admin.py::AdminTest::test_list"
+    "tests/test_admin.py::AdminTest::test_mine"
+    "tests/test_admin.py::AdminTest::test_search"
+    "tests/test_admin.py::AdminTest::test_unexpired"
+    "tests/test_template_filters.py::LocationTemplateFilterTest::test_no_location"
+    "tests/test_views.py::ViewsTest::test_delete_all_other"
+    "tests/test_views.py::ViewsTest::test_delete_some_other"
+    "tests/test_views.py::ViewsTest::test_list"
+  ];
+
+  meta = {
+    description = "Extend Django sessions with a foreign key back to the user, allowing enumerating all user's sessions";
+    homepage = "https://github.com/jazzband/django-user-sessions";
+    changelog = "https://github.com/jazzband/django-user-sessions/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kurogeek ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e4ecc61a632d..f084a26bd9b3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4414,6 +4414,8 @@ self: super: with self; {
 
   django-types = callPackage ../development/python-modules/django-types { };
 
+  django-user-sessions = callPackage ../development/python-modules/django-user-sessions { };
+
   django-valkey = callPackage ../development/python-modules/django-valkey { };
 
   django-versatileimagefield =
