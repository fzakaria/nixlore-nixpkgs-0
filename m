From: "kurogeek" <kurogeek@lmvhaus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/20] python3Packages.django-recurrence: init at 1.11.1
Date: Thu, 08 Jan 2026 09:39:48 +0000
Message-ID: <478011.patch.d5192695eab3@nixpkgs.nixlore.dev>
In-Reply-To: <478011@nixpkgs.nixlore.dev>
References: <478011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478011/commits/d5192695eab37e3d6328e29d77f67086d3d4b796
X-GitHub-Login: kurogeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-recurrence/default.nix             | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-recurrence/default.nix

diff --git a/pkgs/development/python-modules/django-recurrence/default.nix b/pkgs/development/python-modules/django-recurrence/default.nix
new file mode 100644
index 000000000000..507f70aa6ac9
--- /dev/null
+++ b/pkgs/development/python-modules/django-recurrence/default.nix
@@ -0,0 +1,50 @@
+{
+  buildPythonPackage,
+  django,
+  fetchFromGitHub,
+  lib,
+  python-dateutil,
+  pytest-django,
+  pytestCheckHook,
+  pytest-cov,
+  pytest-sugar,
+  setuptools-scm,
+  pythonOlder,
+}:
+buildPythonPackage rec {
+  pname = "django-recurrence";
+  version = "1.11.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "jazzband";
+    repo = "django-recurrence";
+    tag = version;
+    hash = "sha256-Ytf4fFTVFIQ+6IBhwRMtCkonP0POivv4TrYok37nghA=";
+  };
+
+  disabled = pythonOlder "3.7";
+
+  dependencies = [
+    django
+    python-dateutil
+  ];
+
+  build-system = [ setuptools-scm ];
+  doCheck = true;
+  pythonImportsCheck = [ "recurrence" ];
+  nativeCheckInputs = [
+    pytest-django
+    pytest-cov
+    pytest-sugar
+    pytestCheckHook
+  ];
+
+  meta = with lib; {
+    description = "Utility for working with recurring dates in Django.";
+    homepage = "https://github.com/jazzband/django-recurrence";
+    changelog = "https://github.com/jazzband/django-recurrence/releases/tag/${version}";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ kurogeek ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e845fd0e0fae..40d82ef21860 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4336,6 +4336,8 @@ self: super: with self; {
 
   django-ratelimit = callPackage ../development/python-modules/django-ratelimit { };
 
+  django-recurrence = callPackage ../development/python-modules/django-recurrence { };
+
   django-redis = callPackage ../development/python-modules/django-redis { };
 
   django-registration = callPackage ../development/python-modules/django-registration { };
