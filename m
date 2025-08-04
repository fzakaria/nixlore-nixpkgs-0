From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] joycond-cemuhook: unpin setuptools-git-versioning, minor cleanup
Date: Mon, 04 Aug 2025 10:46:38 +0000
Message-ID: <430881.patch.bdf7c7e0caae@nixpkgs.nixlore.dev>
In-Reply-To: <430881@nixpkgs.nixlore.dev>
References: <430881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430881/commits/bdf7c7e0caae6da62013cd70d78029b936c2a1a2
X-GitHub-Login: lucaato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jo/joycond-cemuhook/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/jo/joycond-cemuhook/package.nix b/pkgs/by-name/jo/joycond-cemuhook/package.nix
index 3665b72eefd0..1a5c9dc66cc3 100644
--- a/pkgs/by-name/jo/joycond-cemuhook/package.nix
+++ b/pkgs/by-name/jo/joycond-cemuhook/package.nix
@@ -6,8 +6,8 @@
 
 python3Packages.buildPythonApplication {
   pname = "joycond-cemuhook";
-  pyproject = true;
   version = "0-unstable-2023-08-09";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "joaorb64";
@@ -16,13 +16,17 @@ python3Packages.buildPythonApplication {
     hash = "sha256-K24CEmYWhgkvVX4geg2bylH8TSvHIpsWjsPwY5BpquI=";
   };
 
-  nativeBuildInputs = with python3Packages; [
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'setuptools-git-versioning<2' 'setuptools-git-versioning'
+  '';
+
+  build-system = with python3Packages; [
     setuptools
     setuptools-git-versioning
-    setuptools-git
   ];
 
-  propagatedBuildInputs = with python3Packages; [
+  dependencies = with python3Packages; [
     dbus-python
     evdev
     pyudev
