From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.moretools: drop
Date: Mon, 19 Jan 2026 17:01:32 +0000
Message-ID: <481693.patch.8271c335e3c2@nixpkgs.nixlore.dev>
In-Reply-To: <481693@nixpkgs.nixlore.dev>
References: <481693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481693/commits/8271c335e3c23961c8826e477dd3e5606f2a5c07
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/moretools/default.nix      | 42 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 44 deletions(-)
 delete mode 100644 pkgs/development/python-modules/moretools/default.nix

diff --git a/pkgs/development/python-modules/moretools/default.nix b/pkgs/development/python-modules/moretools/default.nix
deleted file mode 100644
index 091964aabf74..000000000000
--- a/pkgs/development/python-modules/moretools/default.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  six,
-  path,
-  zetup,
-  pytest,
-  decorator,
-}:
-
-buildPythonPackage rec {
-  pname = "moretools";
-  version = "0.1.12";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "73b0469d4f1df6d967508103473f0b1524708adbff71f8f90ef71d9a44226b22";
-  };
-
-  checkPhase = ''
-    py.test test
-  '';
-
-  nativeBuildInputs = [ zetup ];
-  nativeCheckInputs = [
-    six
-    path
-    pytest
-  ];
-  propagatedBuildInputs = [ decorator ];
-
-  meta = {
-    description = ''
-      Many more basic tools for python 2/3 extending itertools, functools, operator and collections
-    '';
-    homepage = "https://bitbucket.org/userzimmermann/python-moretools";
-    license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 761abcba011e..238ac418719e 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -278,6 +278,7 @@ mapAliases {
   mkdocs-minify = throw "'mkdocs-minify' has been renamed to/replaced by 'mkdocs-minify-plugin'"; # Converted to throw 2025-10-29
   mne-python = throw "'mne-python' has been renamed to/replaced by 'mne'"; # Converted to throw 2025-10-29
   modeled = "'modeled' has been removed because it is unmaintained"; # Added 2026-01-19
+  moretools = "'moretools' has been removed because it is unmaintained"; # Added 2026-01-19
   mpris-server = throw "mpris-server was removed because it is unused"; # added 2025-10-31
   msldap-bad = throw "'msldap-bad' has been renamed to/replaced by 'badldap'"; # added 2025-11-06
   mullvad-closest = throw "'mullvad-closest' has been removed as it was unmaintained. Consider using 'mullvad-compass' instead."; # Added 2026-01-13
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ae1ba9f0c72b..8c93f818a2d8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10002,8 +10002,6 @@ self: super: with self; {
 
   moreorless = callPackage ../development/python-modules/moreorless { };
 
-  moretools = callPackage ../development/python-modules/moretools { };
-
   morfessor = callPackage ../development/python-modules/morfessor { };
 
   morphys = callPackage ../development/python-modules/morphys { };
