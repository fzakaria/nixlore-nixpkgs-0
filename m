From: "Peter Lehmann" <xgwq@xnee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] python3Packages.django-handleref: init at 2.0.1
Date: Sat, 20 Sep 2025 14:44:24 +0000
Message-ID: <444659.patch.0b15b5d56e1f@nixpkgs.nixlore.dev>
In-Reply-To: <444659@nixpkgs.nixlore.dev>
References: <444659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444659/commits/0b15b5d56e1f5a025b4615dcbb937c87256d5ff9
X-GitHub-Login: peterablehmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-handleref/default.nix              | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-handleref/default.nix

diff --git a/pkgs/development/python-modules/django-handleref/default.nix b/pkgs/development/python-modules/django-handleref/default.nix
new file mode 100644
index 000000000000..66724202059f
--- /dev/null
+++ b/pkgs/development/python-modules/django-handleref/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  python,
+  fetchPypi,
+}:
+
+python.pkgs.buildPythonPackage rec {
+  pname = "django-handleref";
+  version = "2.0.1";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "django_handleref";
+    inherit version;
+    hash = "sha256-iO72vkgqTet0jKCHZcjicX/PsvOaevNhuz5S5ZfvSh0=";
+  };
+
+  build-system = [
+    python.pkgs.poetry-core
+  ];
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+    --replace poetry.masonry.api poetry.core.masonry.api \
+    --replace "poetry>=" "poetry-core>="
+  '';
+
+  optional-dependencies = with python.pkgs; {
+    docs = [
+      markdown-include
+      mkdocs
+      pymdgen
+    ];
+  };
+
+  pythonImportsCheck = [
+    "django_handleref"
+  ];
+
+  meta = {
+    description = "Django object tracking";
+    homepage = "https://pypi.org/project/django-handleref/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ xgwq ];
+    mainProgram = "django-handleref";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d36330194611..19b078216211 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3943,6 +3943,8 @@ self: super: with self; {
 
   django-guardian = callPackage ../development/python-modules/django-guardian { };
 
+  django-handleref = callPackage ../development/python-modules/django-handleref { };
+
   django-haystack = callPackage ../development/python-modules/django-haystack { };
 
   django-hcaptcha = callPackage ../development/python-modules/django-hcaptcha { };
