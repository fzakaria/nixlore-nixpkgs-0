From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] python3Packages.django-admin-tools: init at 0.9.3
Date: Wed, 11 Nov 2026 18:15:35 +0000
Message-ID: <586836.patch.1cb663ebbad2@nixpkgs.nixlore.dev>
In-Reply-To: <586836@nixpkgs.nixlore.dev>
References: <586836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586836/commits/1cb663ebbad20f67a273aa38bfce92168fcc4d7f
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-admin-tools/default.nix            | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-admin-tools/default.nix

diff --git a/pkgs/development/python-modules/django-admin-tools/default.nix b/pkgs/development/python-modules/django-admin-tools/default.nix
new file mode 100644
index 000000000000..ea385c886cba
--- /dev/null
+++ b/pkgs/development/python-modules/django-admin-tools/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  django,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "django-admin-tools";
+  version = "0.9.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "django-admin-tools";
+    repo = "django-admin-tools";
+    tag = finalAttrs.version;
+    hash = "sha256-Ul+XEAiemDj26lQpJqBV+pxxhUui1YXZkkxO6wPhEOY=";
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
+  checkPhase = ''
+    runHook preCheck
+    python test_proj/manage.py test
+    runHook postCheck
+  '';
+
+  pythonImportsCheck = [
+    "admin_tools"
+  ];
+
+  meta = {
+    description = "Collection of extensions and tools for the Django administration interface";
+    homepage = "https://github.com/django-admin-tools/django-admin-tools";
+    license = lib.licenses.mit;
+    teams = with lib.teams; [ ngi ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6b547a49a506..070893f6ec9f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4623,6 +4623,8 @@ self: super: with self; {
 
   django-admin-sortable2 = callPackage ../development/python-modules/django-admin-sortable2 { };
 
+  django-admin-tools = callPackage ../development/python-modules/django-admin-tools { };
+
   django-agnocomplete = callPackage ../development/python-modules/django-agnocomplete { };
 
   django-allauth = callPackage ../development/python-modules/django-allauth { };
