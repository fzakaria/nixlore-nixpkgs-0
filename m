From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyls-flake8: drop
Date: Sun, 30 Nov 2025 13:20:24 +0000
Message-ID: <466565.patch.c858c3c29f1d@nixpkgs.nixlore.dev>
In-Reply-To: <466565@nixpkgs.nixlore.dev>
References: <466565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466565/commits/c858c3c29f1d9ecf36da53cc0478321a430ccae1
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyls-flake8/default.nix    | 34 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 3 files changed, 1 insertion(+), 36 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pyls-flake8/default.nix

diff --git a/pkgs/development/python-modules/pyls-flake8/default.nix b/pkgs/development/python-modules/pyls-flake8/default.nix
deleted file mode 100644
index da93d28ab60f..000000000000
--- a/pkgs/development/python-modules/pyls-flake8/default.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  flake8,
-  python-lsp-server,
-  pythonOlder,
-}:
-
-buildPythonPackage {
-  pname = "pyls-flake8";
-  version = "0.4.0";
-  format = "setuptools";
-  disabled = pythonOlder "3.6";
-
-  src = fetchFromGitHub {
-    owner = "emanspeaks";
-    repo = "pyls-flake8";
-    rev = "v{version}";
-    sha256 = "14wkmwh8mqr826vdzxhvhdwrnx2akzmnbv3ar391qs4imwqfjx3l";
-  };
-
-  propagatedBuildInputs = [
-    flake8
-    python-lsp-server
-  ];
-
-  meta = with lib; {
-    homepage = "https://github.com/emanspeaks/pyls-flake8";
-    description = "Flake8 plugin for the Python LSP Server";
-    license = licenses.mit;
-    maintainers = with maintainers; [ cpcloud ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 4aaab8ea4c9b..398c0ecba9e5 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -336,6 +336,7 @@ mapAliases {
   PyLD = throw "'PyLD' has been renamed to/replaced by 'pyld'"; # Converted to throw 2025-10-29
   pyliblo = throw "pyliblo is unmaintained upstream and was removed from nixpkgs. Please use pyliblo3 instead"; # added 2025-06-23
   pylit = throw "'pylit' has been removed as it was broken and unmaintained upstream"; # Added 2025-11-29
+  pyls-flake8 = throw "'pyls-flake8' has been removed as it has been unmaintained upstream"; # Added 2025-11-30
   pymc3 = throw "'pymc3' has been renamed to/replaced by 'pymc'"; # Converted to throw 2025-10-29
   pymelcloud = throw "'pymelcloud' has been renamed to/replaced by 'python-melcloud'"; # Converted to throw 2025-10-29
   PyMVGLive = throw "'PyMVGLive' has been renamed to/replaced by 'pymvglive'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 50994fb9362c..7d3d4b131c25 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13668,8 +13668,6 @@ self: super: with self; {
 
   pylru = callPackage ../development/python-modules/pylru { };
 
-  pyls-flake8 = callPackage ../development/python-modules/pyls-flake8 { };
-
   pyls-isort = callPackage ../development/python-modules/pyls-isort { };
 
   pyls-memestra = callPackage ../development/python-modules/pyls-memestra { };
