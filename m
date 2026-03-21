From: "ruby0b" <106119328+ruby0b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.flask-themes2: drop
Date: Sat, 21 Mar 2026 21:10:41 +0000
Message-ID: <502033.patch.338584bd2e39@nixpkgs.nixlore.dev>
In-Reply-To: <502033@nixpkgs.nixlore.dev>
References: <502033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502033/commits/338584bd2e394e8b25d834da5c686da82d304b51
X-GitHub-Login: ruby0b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the only consumer pyload-ng was removed
---
 .../python-modules/flask-themes2/default.nix  | 33 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 3 files changed, 1 insertion(+), 35 deletions(-)
 delete mode 100644 pkgs/development/python-modules/flask-themes2/default.nix

diff --git a/pkgs/development/python-modules/flask-themes2/default.nix b/pkgs/development/python-modules/flask-themes2/default.nix
deleted file mode 100644
index 206ac1f9097b..000000000000
--- a/pkgs/development/python-modules/flask-themes2/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  setuptools,
-  flask,
-  pytestCheckHook,
-}:
-
-buildPythonPackage rec {
-  pname = "flask-themes2";
-  version = "1.0.1";
-  pyproject = true;
-
-  src = fetchPypi {
-    pname = "Flask-Themes2";
-    inherit version;
-    hash = "sha256-gsMgQQXjhDfQRhm7H0kBy8jKxd75WY+PhHR6Rk/PUPs=";
-  };
-
-  nativeBuildInputs = [ setuptools ];
-
-  propagatedBuildInputs = [ flask ];
-
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  meta = {
-    description = "Easily theme your Flask app";
-    homepage = "https://github.com/sysr-q/flask-themes2";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ ruby0b ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index b740bfcb3cf5..a02d28a98388 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -201,6 +201,7 @@ mapAliases {
   filesplit = throw "filesplit has been removed, since it is unmaintained"; # added 2025-08-20
   flask-security-too = throw "'flask-security-too' has been renamed to/replaced by 'flask-security'"; # Converted to throw 2025-10-29
   flask-silk = throw "flask-silk was removed, as it is unmaintained since 2018."; # added 2025-05-25
+  flask-themes2 = throw "'flask-themes2' was removed as the only consumer pyload-ng was removed"; # added 2026-03-21
   flask_assets = throw "'flask_assets' has been renamed to/replaced by 'flask-assets'"; # Converted to throw 2025-10-29
   flask_elastic = throw "'flask_elastic' has been renamed to/replaced by 'flask-elastic'"; # Converted to throw 2025-10-29
   flask_login = throw "'flask_login' has been renamed to/replaced by 'flask-login'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5f614f764f23..d3dcd62aaa71 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5725,8 +5725,6 @@ self: super: with self; {
 
   flask-themer = callPackage ../development/python-modules/flask-themer { };
 
-  flask-themes2 = callPackage ../development/python-modules/flask-themes2 { };
-
   flask-unsign = callPackage ../development/python-modules/flask-unsign { };
 
   flask-versioned = callPackage ../development/python-modules/flask-versioned { };
