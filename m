From: "Superredstone" <patrickcanal3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-post-office: init at 3.11.2
Date: Mon, 27 Jul 2026 11:07:29 +0000
Message-ID: <546257.patch.32ed9cc7777e@nixpkgs.nixlore.dev>
In-Reply-To: <546257@nixpkgs.nixlore.dev>
References: <546257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546257/commits/32ed9cc7777e3af497f6da62f678ca7fd910f7f1
X-GitHub-Login: Superredstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-post_office/default.nix            | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-post_office/default.nix

diff --git a/pkgs/development/python-modules/django-post_office/default.nix b/pkgs/development/python-modules/django-post_office/default.nix
new file mode 100644
index 000000000000..b0d7832dcdbd
--- /dev/null
+++ b/pkgs/development/python-modules/django-post_office/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  django,
+  nh3,
+  ...
+}:
+buildPythonPackage rec {
+  pname = "django-post_office";
+  version = "3.11.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ui";
+    repo = "django-post_office";
+    rev = "v${version}";
+    sha256 = "sha256-tK34vZWtkMeOe6+mfmgJm4aMGr1nDlKlBceBeGRRsjg=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+  ];
+
+  propagatedBuildInputs = [
+    django
+    nh3
+  ];
+
+  meta = {
+    description = "A Django app that allows you to send email asynchronously in Django";
+    homepage = "https://github.com/ui/django-post_office";
+    changelog = "https://github.com/ui/django-post_office/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ Superredstone ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6df32da3a38b..0fee2c3b3d5d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4352,6 +4352,8 @@ self: super: with self; {
 
   django-polymorphic = callPackage ../development/python-modules/django-polymorphic { };
 
+  django-post_office = callPackage ../development/python-modules/django-post_office { };
+
   django-postgres-extra = callPackage ../development/python-modules/django-postgres-extra { };
 
   django-postgres-partition = callPackage ../development/python-modules/django-postgres-partition { };
