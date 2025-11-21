From: "MOIS3Y" <stepan@zhukovsky.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-typer: init at 4.1.1
Date: Fri, 21 Nov 2025 06:22:15 +0000
Message-ID: <463651.patch.3da1a52bae4e@nixpkgs.nixlore.dev>
In-Reply-To: <463651@nixpkgs.nixlore.dev>
References: <463651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463651/commits/3da1a52bae4e470c7f6e5f60f37d5ab0e98c6b9c
X-GitHub-Login: MOIS3Y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-typer/default.nix   | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-typer/default.nix

diff --git a/pkgs/development/python-modules/django-typer/default.nix b/pkgs/development/python-modules/django-typer/default.nix
new file mode 100644
index 000000000000..49ea986b29d3
--- /dev/null
+++ b/pkgs/development/python-modules/django-typer/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  django,
+  typer,
+}:
+
+buildPythonPackage rec {
+  pname = "django-typer";
+  version = "4.1.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "django-commons";
+    repo = pname;
+    tag = "v${version}";
+    hash = "sha256-CULobWIZu3txvpjVHE78leTPUHyPxiSfoWRJbemif1A=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    django
+    typer
+  ];
+
+  pythonImportsCheck = [ "django_typer" ];
+
+  meta = {
+    description = "Define Django management commands with Typer";
+    homepage = "https://django-typer.readthedocs.io";
+    changelog = "https://django-typer.readthedocs.io/en/stable/changelog.html";
+    license = lib.licenses.mit;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 02eeba3d28cf..733cf8fbbddc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4963,6 +4963,8 @@ self: super: with self; {
 
   django-two-factor-auth = callPackage ../development/python-modules/django-two-factor-auth { };
 
+  django-typer = callPackage ../development/python-modules/django-typer { };
+
   django-types = callPackage ../development/python-modules/django-types { };
 
   django-user-sessions = callPackage ../development/python-modules/django-user-sessions { };
