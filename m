From: "Jack Rosenberg" <mail@jackr.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonPackages.fusepy: drop
Date: Wed, 20 May 2026 19:15:38 +0000
Message-ID: <522342.patch.19a0018c0889@nixpkgs.nixlore.dev>
In-Reply-To: <522342@nixpkgs.nixlore.dev>
References: <522342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522342/commits/19a0018c0889ccfbd2ac15287c9d436c9d61ab53
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fusepy/default.nix         | 41 -------------------
 pkgs/top-level/python-aliases.nix             |  2 +
 2 files changed, 2 insertions(+), 41 deletions(-)
 delete mode 100644 pkgs/development/python-modules/fusepy/default.nix

diff --git a/pkgs/development/python-modules/fusepy/default.nix b/pkgs/development/python-modules/fusepy/default.nix
deleted file mode 100644
index 34e17fb6daf2..000000000000
--- a/pkgs/development/python-modules/fusepy/default.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  lib,
-  stdenv,
-  buildPythonPackage,
-  fetchPypi,
-  pkgs,
-}:
-
-buildPythonPackage rec {
-  pname = "fusepy";
-  version = "3.0.1";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "1gg69qfi9pjcic3g98l8ya64rw2vc1bp8gsf76my6gglq8z7izvj";
-  };
-
-  propagatedBuildInputs = [ pkgs.fuse ];
-
-  # No tests included
-  doCheck = false;
-
-  # On macOS, users are expected to install macFUSE. This means fusepy should
-  # be able to find libfuse in /usr/local/lib.
-  patchPhase = lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
-    substituteInPlace fuse.py --replace \
-      "find_library('fuse')" "'${lib.getLib pkgs.fuse}/lib/libfuse.so'"
-  '';
-
-  meta = {
-    description = "Simple ctypes bindings for FUSE";
-    longDescription = ''
-      Python module that provides a simple interface to FUSE and MacFUSE.
-      It's just one file and is implemented using ctypes.
-    '';
-    homepage = "https://github.com/terencehonles/fusepy";
-    license = lib.licenses.isc;
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index a7520ae5352d..307533fcd993 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -210,6 +210,8 @@ mapAliases {
   fenics = throw "fenics has been removed, use fenics-dolfinx instead"; # added 2025-08-07
   filebrowser_safe = throw "'filebrowser_safe' has been renamed to/replaced by 'filebrowser-safe'"; # Converted to throw 2025-10-29
   filesplit = throw "filesplit has been removed, since it is unmaintained"; # added 2025-08-20
+  fusepy = throw "'fusepy has been removed, since it is unmaintained and depends on fuse2. Consider using 'mfusepy' instead'"; # Added 2026-05-20
+
   flake8-future-import = throw "'flake8-future-import' has been removed as it was unmaintained upstream"; # Added 2026-03-22
   flask-security-too = throw "'flask-security-too' has been renamed to/replaced by 'flask-security'"; # Converted to throw 2025-10-29
   flask-silk = throw "flask-silk was removed, as it is unmaintained since 2018."; # added 2025-05-25
