From: "Henry-Hiles" <henry@henryhiles.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mpris-server: drop
Date: Fri, 31 Oct 2025 18:15:37 +0000
Message-ID: <457319.patch.d698f37523bb@nixpkgs.nixlore.dev>
In-Reply-To: <457319@nixpkgs.nixlore.dev>
References: <457319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457319/commits/d698f37523bb5c39e9ece747959ea6438089de4d
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mpris-server/default.nix   | 44 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 46 deletions(-)
 delete mode 100644 pkgs/development/python-modules/mpris-server/default.nix

diff --git a/pkgs/development/python-modules/mpris-server/default.nix b/pkgs/development/python-modules/mpris-server/default.nix
deleted file mode 100644
index 12c21f90cd9e..000000000000
--- a/pkgs/development/python-modules/mpris-server/default.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  emoji,
-  pydbus,
-  pygobject3,
-  unidecode,
-  setuptools,
-  strenum,
-}:
-buildPythonPackage rec {
-  pname = "mpris-server";
-  version = "0.9.6";
-  pyproject = true;
-
-  src = fetchPypi {
-    pname = "mpris_server";
-    inherit version;
-    hash = "sha256-T0ZeDQiYIAhKR8aw3iv3rtwzc+R0PTQuIh6+Hi4rIHQ=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    emoji
-    pydbus
-    pygobject3
-    strenum
-    unidecode
-  ];
-
-  pythonImportsCheck = [ "mpris_server" ];
-
-  # upstream has no tests
-  doCheck = false;
-
-  meta = {
-    description = "Publish a MediaPlayer2 MPRIS device to D-Bus";
-    homepage = "https://pypi.org/project/mpris-server/";
-    license = lib.licenses.agpl3Only;
-    maintainers = with lib.maintainers; [ quadradical ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index d088cdef7c94..01070497f123 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -272,6 +272,7 @@ mapAliases {
   mkdocs-macros = mkdocs-macros-plugin; # added 2025-09-02
   mkdocs-minify = throw "'mkdocs-minify' has been renamed to/replaced by 'mkdocs-minify-plugin'"; # Converted to throw 2025-10-29
   mne-python = throw "'mne-python' has been renamed to/replaced by 'mne'"; # Converted to throw 2025-10-29
+  mpris-server = throw "mpris-server was removed because it is unused"; # added 2025-10-31
   msldap-bad = throw "'msldap-bad' has been renamed to/replaced by 'badldap'"; # added 2025-11-06
   multi_key_dict = throw "'multi_key_dict' has been renamed to/replaced by 'multi-key-dict'"; # Converted to throw 2025-10-29
   mutag = throw "mutag has been removed because it is unmaintained since 2018"; # added 2025-05-25
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1cdfd4fe7b2a..e0f4adf155a4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10004,8 +10004,6 @@ self: super: with self; {
 
   mpmath = callPackage ../development/python-modules/mpmath { };
 
-  mpris-server = callPackage ../development/python-modules/mpris-server { };
-
   mprisify = callPackage ../development/python-modules/mprisify { };
 
   mpv = callPackage ../development/python-modules/mpv { inherit (pkgs) mpv; };
