From: "Peter Lehmann" <xgwq@xnee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] python3Packages.django-peeringdb: init at 3.6.0
Date: Sat, 20 Sep 2025 14:44:26 +0000
Message-ID: <444659.patch.d59a0e4a0dc6@nixpkgs.nixlore.dev>
In-Reply-To: <444659@nixpkgs.nixlore.dev>
References: <444659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444659/commits/d59a0e4a0dc6992e75b4d82cf1daedcd08ac4c84
X-GitHub-Login: peterablehmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-peeringdb/default.nix              | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-peeringdb/default.nix

diff --git a/pkgs/development/python-modules/django-peeringdb/default.nix b/pkgs/development/python-modules/django-peeringdb/default.nix
new file mode 100644
index 000000000000..985d606396d0
--- /dev/null
+++ b/pkgs/development/python-modules/django-peeringdb/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  python,
+  fetchPypi,
+}:
+
+python.pkgs.buildPythonPackage rec {
+  pname = "django-peeringdb";
+  version = "3.6.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "django_peeringdb";
+    inherit version;
+    hash = "sha256-ukz7uqfmRz7qNsnFKjEG3eiNJHOOZOv/iXWxekLS+g0=";
+  };
+
+  build-system = [
+    python.pkgs.hatchling
+  ];
+
+  dependencies = with python.pkgs; [
+    asgiref
+    django
+    django-countries
+    django-handleref
+    django-inet
+  ];
+
+  pythonImportsCheck = [
+    "django_peeringdb"
+  ];
+
+  meta = {
+    description = "PeeringDB Django models";
+    homepage = "https://pypi.org/project/django-peeringdb/";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ xgwq ];
+    mainProgram = "django-peeringdb";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e3597e280e8e..05b04eab4c30 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4035,6 +4035,8 @@ self: super: with self; {
 
   django-payments = callPackage ../development/python-modules/django-payments { };
 
+  django-peeringdb = callPackage ../development/python-modules/django-peeringdb { };
+
   django-pgactivity = callPackage ../development/python-modules/django-pgactivity { };
 
   django-pghistory = callPackage ../development/python-modules/django-pghistory { };
