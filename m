From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] python3Packages.django-admin-data-views: init at 0.4.3
Date: Mon, 25 May 2026 02:49:21 +0000
Message-ID: <523852.patch.7da56a2b1950@nixpkgs.nixlore.dev>
In-Reply-To: <523852@nixpkgs.nixlore.dev>
References: <523852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523852/commits/7da56a2b1950f3e91d9b34e7ea6d3dbf395b665a
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Pyrox <pyrox@pyrox.dev>
---
 .../django-admin-data-views/default.nix       | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-admin-data-views/default.nix

diff --git a/pkgs/development/python-modules/django-admin-data-views/default.nix b/pkgs/development/python-modules/django-admin-data-views/default.nix
new file mode 100644
index 000000000000..cbdb7d64897e
--- /dev/null
+++ b/pkgs/development/python-modules/django-admin-data-views/default.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+  django,
+  django-settings-holder,
+  pytestCheckHook,
+  pytest-django,
+  freezegun,
+  beautifulsoup4,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "django-admin-data-views";
+  version = "0.4.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "MrThearMan";
+    repo = "django-admin-data-views";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-sHiocm5clvVMKSRYUfb6UlWdLud+9aeCHRYIDOW3BUY=";
+  };
+
+  build-system = [
+    poetry-core
+  ];
+
+  dependencies = [
+    django
+    django-settings-holder
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-django
+    freezegun
+    beautifulsoup4
+  ];
+
+  pythonImportsCheck = [ "admin_data_views" ];
+
+  meta = {
+    changelog = "https://github.com/MrThearMan/django-admin-data-views/releases/tag/v${finalAttrs.version}";
+    description = "Add custom data views to Django admin panel";
+    homepage = "https://github.com/MrThearMan/django-admin-data-views";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ philocalyst ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f79c481a90b5..bb5c68410b5a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4665,6 +4665,8 @@ self: super: with self; {
   # LTS with mainsteam support
   django = self.django_5;
 
+  django-admin-data-views = callPackage ../development/python-modules/django-admin-data-views { };
+
   django-admin-sortable2 = callPackage ../development/python-modules/django-admin-sortable2 { };
 
   django-agnocomplete = callPackage ../development/python-modules/django-agnocomplete { };
