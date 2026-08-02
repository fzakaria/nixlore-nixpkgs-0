From: "staticdev" <staticdev-support@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.django-db-geventpool: init at 4.0.8
Date: Sun, 02 Aug 2026 19:35:40 +0000
Message-ID: <548530.patch.ac83c85faff5@nixpkgs.nixlore.dev>
In-Reply-To: <548530@nixpkgs.nixlore.dev>
References: <548530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548530/commits/ac83c85faff5559121626c7cde35f5d8689b0293
X-GitHub-Login: staticdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Sisyphus (OhMyOpenCode / Kimi K2.7-code)
---
 .../django-db-geventpool/default.nix          | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-db-geventpool/default.nix

diff --git a/pkgs/development/python-modules/django-db-geventpool/default.nix b/pkgs/development/python-modules/django-db-geventpool/default.nix
new file mode 100644
index 000000000000..05b038cc8cda
--- /dev/null
+++ b/pkgs/development/python-modules/django-db-geventpool/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  hatchling,
+  django,
+  psycopg,
+  gevent,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "django-db-geventpool";
+  version = "4.0.8";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "django_db_geventpool";
+    inherit (finalAttrs) version;
+    hash = "sha256-jqEA5IFRUnL3bHf03zuzQBzoOMl1SXgtDTD6+ZDQy/Q=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    django
+    psycopg
+    gevent
+  ];
+
+  pythonImportsCheck = [ "django_db_geventpool" ];
+
+  meta = {
+    description = "Another DB pool using gevent for PostgreSQL DB";
+    homepage = "https://github.com/jneight/django-db-geventpool";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ staticdev ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index df6b03ec5ba0..0cae72824f4b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4543,6 +4543,8 @@ self: super: with self; {
 
   django-currentuser = callPackage ../development/python-modules/django-currentuser { };
 
+  django-db-geventpool = callPackage ../development/python-modules/django-db-geventpool { };
+
   django-dbbackup = callPackage ../development/python-modules/django-dbbackup { };
 
   django-debug-toolbar = callPackage ../development/python-modules/django-debug-toolbar { };
