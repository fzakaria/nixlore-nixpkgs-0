From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.django-amenities: init at 0-unstable-2025-09-17
Date: Sun, 09 Nov 2025 08:53:34 +0000
Message-ID: <460003.patch.e877cc6ac89c@nixpkgs.nixlore.dev>
In-Reply-To: <460003@nixpkgs.nixlore.dev>
References: <460003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460003/commits/e877cc6ac89c318eee012ae80ccbfaaafb58d712
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-amenities/default.nix              | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-amenities/default.nix

diff --git a/pkgs/development/python-modules/django-amenities/default.nix b/pkgs/development/python-modules/django-amenities/default.nix
new file mode 100644
index 000000000000..a20bc2e24fbc
--- /dev/null
+++ b/pkgs/development/python-modules/django-amenities/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  django,
+  pythonOlder,
+  setuptools,
+  fetchFromGitHub,
+  lxml,
+}:
+
+buildPythonPackage rec {
+  pname = "django-amenities";
+  version = "0-unstable-2025-09-17";
+  pyproject = true;
+
+  disabled = pythonOlder "3.10";
+
+  src = fetchFromGitHub {
+    owner = "okfde";
+    repo = "django-amenities";
+    # No tagged release yet
+    rev = "0b2a1298f3f6d121d2c9d628587a74d9d9f9d57f";
+    hash = "sha256-GsHfFAbfJ84JG6ROGx9QOccAjBrEFpebPKFNcfR4D9w=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ lxml ];
+
+  nativeCheckInputs = [ django ];
+
+  pythonImportsCheck = [ "django_amenities" ];
+
+  meta = {
+    description = "Django App to import and store OpenStreetMap nodes";
+    homepage = "https://github.com/okfde/django-amenities";
+    changelog = "https://github.com/okfde/django-amenities/blob/${src.rev}/CHANGELOG";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ onny ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index efb4b2362f3d..7d7a1fad4ce9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4527,6 +4527,8 @@ self: super: with self; {
 
   django-anymail = callPackage ../development/python-modules/django-anymail { };
 
+  django-amenities = callPackage ../development/python-modules/django-amenities { };
+
   django-app-helper = callPackage ../development/python-modules/django-app-helper { };
 
   django-appconf = callPackage ../development/python-modules/django-appconf { };
