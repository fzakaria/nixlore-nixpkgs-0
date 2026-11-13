From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.django-fsm-2: init at 4.2.4
Date: Fri, 13 Nov 2026 22:29:41 +0000
Message-ID: <587868.patch.5b7cac03e27b@nixpkgs.nixlore.dev>
In-Reply-To: <587868@nixpkgs.nixlore.dev>
References: <587868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587868/commits/5b7cac03e27b30d23b5c35c816e3df757871c079
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-fsm-2/default.nix   | 57 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-fsm-2/default.nix

diff --git a/pkgs/development/python-modules/django-fsm-2/default.nix b/pkgs/development/python-modules/django-fsm-2/default.nix
new file mode 100644
index 000000000000..ff67442caffc
--- /dev/null
+++ b/pkgs/development/python-modules/django-fsm-2/default.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  hatchling,
+
+  # dependencies
+  django,
+  django-stubs-ext,
+
+  # optional-dependencies
+  graphviz,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "django-fsm-2";
+  # 4.3.0 changed the `State.get_state` signature, breaking inventree
+  version = "4.2.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "django-commons";
+    repo = "django-fsm-2";
+    tag = finalAttrs.version;
+    hash = "sha256-iSFNhAJNrag7EeLO55TFonGU9E0P1mqJtR8PGwK1QCk=";
+  };
+
+  build-system = [
+    hatchling
+  ];
+
+  dependencies = [
+    django
+    django-stubs-ext
+  ];
+
+  optional-dependencies = {
+    graphviz = [
+      graphviz
+    ];
+  };
+
+  pythonImportsCheck = [ "django_fsm" ];
+
+  # The test suite requires django-fsm-log (not packaged, and itself depends on django-fsm-2)
+  doCheck = false;
+
+  meta = {
+    description = "Django friendly finite state machine support";
+    homepage = "https://github.com/django-commons/django-fsm-2";
+    changelog = "https://github.com/django-commons/django-fsm-2/blob/${finalAttrs.src.tag}/CHANGELOG.rst";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e155cd5f9bba..15bbdbc2d222 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4741,6 +4741,8 @@ self: super: with self; {
 
   django-fsm = callPackage ../development/python-modules/django-fsm { };
 
+  django-fsm-2 = callPackage ../development/python-modules/django-fsm-2 { };
+
   django-google-analytics-app =
     callPackage ../development/python-modules/django-google-analytics-app
       { };
