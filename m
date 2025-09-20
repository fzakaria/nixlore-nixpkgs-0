From: "Peter Lehmann" <xgwq@xnee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] python3Packages.django-inet: init at 1.1.1
Date: Sat, 20 Sep 2025 14:44:25 +0000
Message-ID: <444659.patch.41ed11d43db5@nixpkgs.nixlore.dev>
In-Reply-To: <444659@nixpkgs.nixlore.dev>
References: <444659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444659/commits/41ed11d43db566e4ed4ee58c192d69b2817eac25
X-GitHub-Login: peterablehmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-inet/default.nix    | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-inet/default.nix

diff --git a/pkgs/development/python-modules/django-inet/default.nix b/pkgs/development/python-modules/django-inet/default.nix
new file mode 100644
index 000000000000..c750e012eacb
--- /dev/null
+++ b/pkgs/development/python-modules/django-inet/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  python,
+  fetchPypi,
+}:
+
+python.pkgs.buildPythonPackage rec {
+  pname = "django-inet";
+  version = "1.1.1";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-PflusfnOk2EiOREjQ01pUg13NmG/yteDWiuidv1L7D8=";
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
+  pythonImportsCheck = [
+    "django_inet"
+  ];
+
+  meta = {
+    description = "Django internet utilities";
+    homepage = "https://pypi.org/project/django-inet/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ xgwq ];
+    mainProgram = "django-inet";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 19b078216211..e3597e280e8e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3961,6 +3961,8 @@ self: super: with self; {
 
   django-import-export = callPackage ../development/python-modules/django-import-export { };
 
+  django-inet = callPackage ../development/python-modules/django-inet { };
+
   django-ipware = callPackage ../development/python-modules/django-ipware { };
 
   django-jinja = callPackage ../development/python-modules/django-jinja2 { };
