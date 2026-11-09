From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3.pkgs.django-fsm-2: Init at 4.2.4
Date: Mon, 09 Nov 2026 10:38:53 +0000
Message-ID: <585372.patch.bd76af7f93cf@nixpkgs.nixlore.dev>
In-Reply-To: <585372@nixpkgs.nixlore.dev>
References: <585372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585372/commits/bd76af7f93cfc443b626b8967d79079912dbdfa2
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-fsm-2/default.nix   | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-fsm-2/default.nix

diff --git a/pkgs/development/python-modules/django-fsm-2/default.nix b/pkgs/development/python-modules/django-fsm-2/default.nix
new file mode 100644
index 000000000000..0f91307aa4ff
--- /dev/null
+++ b/pkgs/development/python-modules/django-fsm-2/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  django,
+  django-stubs-ext,
+  typing-extensions,
+  pythonOlder,
+}:
+
+buildPythonPackage rec {
+  pname = "django-fsm-2";
+  version = "4.2.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "django-commons";
+    repo = "django-fsm-2";
+    tag = version;
+    hash = "sha256-iSFNhAJNrag7EeLO55TFonGU9E0P1mqJtR8PGwK1QCk=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    django
+    django-stubs-ext
+  ]
+  ++ lib.optionals (pythonOlder "3.12") [ typing-extensions ];
+
+  # The upstream test suite depends on django-fsm-log and django-unfold,
+  # which are not packaged in nixpkgs yet.
+  doCheck = false;
+
+  pythonImportsCheck = [ "django_fsm" ];
+
+  meta = {
+    description = "Django friendly finite state machine support";
+    homepage = "https://github.com/django-commons/django-fsm-2";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.kurogeek ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d3faa582da1d..36497967f7d1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4735,6 +4735,8 @@ self: super: with self; {
 
   django-fsm = callPackage ../development/python-modules/django-fsm { };
 
+  django-fsm-2 = callPackage ../development/python-modules/django-fsm-2 { };
+
   django-google-analytics-app =
     callPackage ../development/python-modules/django-google-analytics-app
       { };
