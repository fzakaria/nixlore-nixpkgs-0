From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.nitpick: drop
Date: Mon, 25 Aug 2025 21:56:05 +0000
Message-ID: <436909.patch.19fcd43f3279@nixpkgs.nixlore.dev>
In-Reply-To: <436909@nixpkgs.nixlore.dev>
References: <436909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436909/commits/19fcd43f3279f3396f030241445198eabc19eb00
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/nitpick/default.nix    | 41 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 43 deletions(-)
 delete mode 100644 pkgs/applications/version-management/nitpick/default.nix

diff --git a/pkgs/applications/version-management/nitpick/default.nix b/pkgs/applications/version-management/nitpick/default.nix
deleted file mode 100644
index 06725dae6884..000000000000
--- a/pkgs/applications/version-management/nitpick/default.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  fetchFromGitHub,
-  buildPythonPackage,
-  lib,
-  isPy27,
-}:
-
-buildPythonPackage rec {
-  pname = "nitpick";
-  version = "1.1";
-
-  format = "other";
-  disabled = !isPy27;
-
-  src = fetchFromGitHub {
-    owner = "travisb-ca";
-    repo = pname;
-    rev = version;
-    sha256 = "11gn6nc6ypwivy20bx1r0rm2giblwx6jv485zk875a9pdbcwbrf6";
-  };
-
-  installPhase = ''
-    mkdir -p $out/share/src
-    install -m 755 -t $out/share/src nitpick.py
-
-    mkdir -p $out/bin
-    ln -s $out/share/src/nitpick.py $out/bin/nitpick
-  '';
-
-  meta = {
-    description = "Distributed issue tracker";
-    longDescription = ''
-      Nitpick is a distributed issue tracker. It helps keep track of which nits you
-      should pick. It's intended to be used with source code such that the issues can
-      follow the code via whatever VCS or distribution mechanism.
-    '';
-    homepage = "http://travisbrown.ca/projects/nitpick/docs/nitpick.html";
-    license = with lib.licenses; gpl2;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index cb4854915657..cd0df1d9368f 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -459,6 +459,7 @@ mapAliases ({
   mypy-boto3-mobile = throw "mypy-boto3-mobile was removed because it is unmaintained"; # added 2024-09-04
   net2grid = gridnet; # add 2022-04-22
   nghttp2 = throw "in 1.52.0 removed deprecated python bindings."; # added 2023-06-08
+  nitpick = throw "'nitpick' has been removed because it was unmaintained upstream since 2017 and using python2"; # added 2025-08-25
   niko-home-control = throw "niko-home-control was removed because Home Assistant switched to nhc"; # added 2025-01-09
   ninja-python = ninja; # add 2022-08-03
   nixpkgs = throw "nixpkgs has been removed as its dependency pythonix was removed"; # added 2025-07-24
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1933dcc869dc..bfff5bc0a998 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10431,8 +10431,6 @@ self: super: with self; {
 
   nitime = callPackage ../development/python-modules/nitime { };
 
-  nitpick = callPackage ../applications/version-management/nitpick { };
-
   nitransforms = callPackage ../development/python-modules/nitransforms { };
 
   nitrokey = callPackage ../development/python-modules/nitrokey { };
