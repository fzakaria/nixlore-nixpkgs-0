From: "kurogeek" <kurogeek@lmvhaus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-xforwardedfor-middleware: init at 2.0
Date: Fri, 27 Mar 2026 10:27:24 +0000
Message-ID: <504013.patch.1799a464abc8@nixpkgs.nixlore.dev>
In-Reply-To: <504013@nixpkgs.nixlore.dev>
References: <504013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504013/commits/1799a464abc8867a95411fbadc1986fe7d46d80f
X-GitHub-Login: kurogeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../default.nix                               | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-xforwardedfor-middleware/default.nix

diff --git a/pkgs/development/python-modules/django-xforwardedfor-middleware/default.nix b/pkgs/development/python-modules/django-xforwardedfor-middleware/default.nix
new file mode 100644
index 000000000000..dff1cca50560
--- /dev/null
+++ b/pkgs/development/python-modules/django-xforwardedfor-middleware/default.nix
@@ -0,0 +1,38 @@
+{
+  buildPythonPackage,
+  django,
+  fetchFromGitHub,
+  lib,
+  setuptools,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "django-xforwardedfor-middleware";
+  version = "2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "allo-";
+    repo = "django-xforwardedfor-middleware";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-dDXSb17kXOSeIgY6wid1QFHhUjrapasWgCEb/El51eA=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    django
+  ];
+
+  # No tests on upstream
+  doCheck = false;
+
+  pythonImportsCheck = [ "x_forwarded_for" ];
+
+  meta = {
+    description = "Use the X-Forwarded-For header to get the real ip of a request";
+    homepage = "https://github.com/allo-/django-xforwardedfor-middleware";
+    changelog = "https://github.com/allo-/django-xforwardedfor-middleware/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.publicDomain;
+    maintainers = with lib.maintainers; [ kurogeek ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bffdd977ba0f..ac0d8f1066de 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4426,6 +4426,10 @@ self: super: with self; {
 
   django-widget-tweaks = callPackage ../development/python-modules/django-widget-tweaks { };
 
+  django-xforwardedfor-middleware =
+    callPackage ../development/python-modules/django-xforwardedfor-middleware
+      { };
+
   # LTS in extended support phase
   django_4 = callPackage ../development/python-modules/django/4.nix { };
 
