From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pygpgme: drop
Date: Sun, 02 Aug 2026 21:57:12 +0000
Message-ID: <548591.patch.76282c4eb31d@nixpkgs.nixlore.dev>
In-Reply-To: <548591@nixpkgs.nixlore.dev>
References: <548591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548591/commits/76282c4eb31d9bab9bd2536065982a1f73c3e30d
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pygpgme/default.nix        | 35 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 3 files changed, 1 insertion(+), 37 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pygpgme/default.nix

diff --git a/pkgs/development/python-modules/pygpgme/default.nix b/pkgs/development/python-modules/pygpgme/default.nix
deleted file mode 100644
index f04f0898c6b7..000000000000
--- a/pkgs/development/python-modules/pygpgme/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchurl,
-  gpg,
-  isPyPy,
-  pythonAtLeast,
-}:
-
-buildPythonPackage rec {
-  version = "0.3";
-  format = "setuptools";
-  pname = "pygpgme";
-
-  # Native code doesn't compile against the C API of Python 3.11:
-  # https://bugs.launchpad.net/pygpgme/+bug/1996122
-  disabled = isPyPy || pythonAtLeast "3.11";
-
-  src = fetchurl {
-    url = "https://launchpad.net/pygpgme/trunk/${version}/+download/${pname}-${version}.tar.gz";
-    sha256 = "5fd887c407015296a8fd3f4b867fe0fcca3179de97ccde90449853a3dfb802e1";
-  };
-
-  # error: invalid command 'test'
-  doCheck = false;
-
-  propagatedBuildInputs = [ gpg ];
-
-  meta = {
-    homepage = "https://launchpad.net/pygpgme";
-    description = "Python wrapper for the GPGME library";
-    license = lib.licenses.lgpl21;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index b9e1bc0722a2..51cdeeb74912 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -491,6 +491,7 @@ mapAliases {
   pygame_sdl2 = throw "'pygame_sdl2' has been renamed to/replaced by 'pygame-sdl2'"; # Converted to throw 2025-10-29
   PyGithub = throw "'PyGithub' has been renamed to/replaced by 'pygithub'"; # Converted to throw 2025-10-29
   pygls_2 = pygls; # added 2026-01-05
+  pygpgme = throw "'pygpgme' has been removed as it was unmaintained and broken"; # Added 2026-08-02
   pygtk = throw "pygtk has been removed because it was not supported by python3"; # Added 2026-01-14
   pyheif = throw "pyheif has been removed due to lack of upstream maintenance and breakage. Use `pillow-heif` instead."; # added 2025-09-17
   pyhidra = throw "'pyhidra' has been removed as it was incorporated into upstream and renamed 'pyghidra'"; # Added 2026-04-21
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4be55798cb7b..1a932bd09c26 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14699,8 +14699,6 @@ self: super: with self; {
 
   pygount = callPackage ../development/python-modules/pygount { };
 
-  pygpgme = callPackage ../development/python-modules/pygpgme { };
-
   pygraphviz = callPackage ../development/python-modules/pygraphviz { inherit (pkgs) graphviz; };
 
   pygreat = callPackage ../development/python-modules/pygreat { };
