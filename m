From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.jsonfield: drop
Date: Sat, 08 Nov 2025 13:15:15 +0000
Message-ID: <459747.patch.f866a40ce34b@nixpkgs.nixlore.dev>
In-Reply-To: <459747@nixpkgs.nixlore.dev>
References: <459747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459747/commits/f866a40ce34ba7cb9202ea34d2b897ff555805f9
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

jsonfield is broken [1] and deprecated upstream [2] since Django 3.1
introduced a native `JSONField`.

[1] https://hydra.nixos.org/build/310446657
[2] https://github.com/rpkilby/jsonfield/
---
 .../python-modules/jsonfield/default.nix      | 35 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 3 files changed, 1 insertion(+), 37 deletions(-)
 delete mode 100644 pkgs/development/python-modules/jsonfield/default.nix

diff --git a/pkgs/development/python-modules/jsonfield/default.nix b/pkgs/development/python-modules/jsonfield/default.nix
deleted file mode 100644
index b6139135a560..000000000000
--- a/pkgs/development/python-modules/jsonfield/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  lib,
-  fetchPypi,
-  buildPythonPackage,
-  django,
-  pytestCheckHook,
-  pytest-django,
-}:
-
-buildPythonPackage rec {
-  pname = "jsonfield";
-  version = "3.2.0";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "sha256-ylOHG8MwiuT0zdw7T5ntXG/Gq7GDL7+0mbxtpWbHDko=";
-  };
-
-  nativeCheckInputs = [
-    pytestCheckHook
-    pytest-django
-  ];
-
-  preCheck = "export DJANGO_SETTINGS_MODULE=tests.settings";
-
-  propagatedBuildInputs = [ django ];
-
-  meta = with lib; {
-    description = "Reusable model field that allows you to store validated JSON, automatically handling serialization to and from the database";
-    homepage = "https://github.com/rpkilby/jsonfield/";
-    license = licenses.mit;
-    maintainers = with maintainers; [ mrmebelman ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index bd55bef928de..e69c9f8c2351 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -214,6 +214,7 @@ mapAliases {
   jinja2_pluralize = throw "'jinja2_pluralize' has been renamed to/replaced by 'jinja2-pluralize'"; # Converted to throw 2025-10-29
   jinja2_time = throw "'jinja2_time' has been renamed to/replaced by 'jinja2-time'"; # Converted to throw 2025-10-29
   JPype1 = throw "'JPype1' has been renamed to/replaced by 'jpype1'"; # Converted to throw 2025-10-29
+  jsonfield = throw "'jsonfield' has been removed as it was broken and deprecated upstream. Consider using Django's native `JSONField` instead."; # Added 2025-11-08
   jsonpath_rw = throw "'jsonpath_rw' has been renamed to/replaced by 'jsonpath-rw'"; # Converted to throw 2025-10-29
   jupyter-server-ydoc = throw "'jupyter-server-ydoc' has been renamed to/replaced by 'jupyter-collaboration'"; # Converted to throw 2025-10-29
   jupyter_client = throw "'jupyter_client' has been renamed to/replaced by 'jupyter-client'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ecc31ff35bc8..79ecaf855427 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7610,8 +7610,6 @@ self: super: with self; {
 
   jsonfeed = callPackage ../development/python-modules/jsonfeed { };
 
-  jsonfield = callPackage ../development/python-modules/jsonfield { };
-
   jsonformatter = callPackage ../development/python-modules/jsonformatter { };
 
   jsonlines = callPackage ../development/python-modules/jsonlines { };
