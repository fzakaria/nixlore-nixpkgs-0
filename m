From: "June Stepp" <git@junestepp.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] python3Packages.django-cache-memoize: init at 0.2.1
Date: Mon, 20 Oct 2025 19:56:08 +0000
Message-ID: <453976.patch.30aa29b3c110@nixpkgs.nixlore.dev>
In-Reply-To: <453976@nixpkgs.nixlore.dev>
References: <453976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453976/commits/30aa29b3c11057d6a4c421cca9999d021d7f12f1
X-GitHub-Login: JuneStepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-cache-memoize/default.nix          | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-cache-memoize/default.nix

diff --git a/pkgs/development/python-modules/django-cache-memoize/default.nix b/pkgs/development/python-modules/django-cache-memoize/default.nix
new file mode 100644
index 000000000000..440bad6c27da
--- /dev/null
+++ b/pkgs/development/python-modules/django-cache-memoize/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  django,
+  pytestCheckHook,
+  pytest-cov-stub,
+  pytest-django,
+  nix-update-script,
+}:
+
+buildPythonPackage rec {
+  pname = "django-cache-memoize";
+  version = "0.2.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "peterbe";
+    repo = "django-cache-memoize";
+    # No tags. See <https://github.com/peterbe/django-cache-memoize/issues/60>.
+    rev = "9a0dc28315b9bd2848973d38b6f63a400a0e0526";
+    hash = "sha256-oORTN53s9GVHiY9tbx5FKb7ygkYUKWgPRJusdB0RfcA=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    django
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-cov-stub
+    pytest-django
+  ];
+
+  pythonImportsCheck = [ "cache_memoize" ];
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
+
+  meta = {
+    description = "Django utility for a memoization decorator that uses the Django cache framework";
+    homepage = "https://github.com/peterbe/django-cache-memoize";
+    changelog = "https://github.com/peterbe/django-cache-memoize/blob/${src.rev}/CHANGELOG.rst";
+    license = lib.licenses.mpl20;
+    teams = [ lib.teams.ngi ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 53d0d51a95cc..289b71b982c8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3937,6 +3937,8 @@ self: super: with self; {
 
   django-cachalot = callPackage ../development/python-modules/django-cachalot { };
 
+  django-cache-memoize = callPackage ../development/python-modules/django-cache-memoize { };
+
   django-cache-url = callPackage ../development/python-modules/django-cache-url { };
 
   django-cacheops = callPackage ../development/python-modules/django-cacheops { };
