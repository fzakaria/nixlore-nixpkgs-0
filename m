From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pygame-ce: 2.5.5 -> 2.5.6
Date: Sat, 08 Nov 2025 18:07:51 +0000
Message-ID: <459826.patch.ce6097a96dfa@nixpkgs.nixlore.dev>
In-Reply-To: <459826@nixpkgs.nixlore.dev>
References: <459826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459826/commits/ce6097a96dfa07ca91c01063671af99aabc0c4fe
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 .../python-modules/pygame-ce/default.nix      | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/pygame-ce/default.nix b/pkgs/development/python-modules/pygame-ce/default.nix
index ed120e12e761..9066554f3078 100644
--- a/pkgs/development/python-modules/pygame-ce/default.nix
+++ b/pkgs/development/python-modules/pygame-ce/default.nix
@@ -25,13 +25,14 @@
   SDL2_mixer,
   SDL2_ttf,
   numpy,
+  astroid,
 
   pygame-gui,
 }:
 
 buildPythonPackage rec {
   pname = "pygame-ce";
-  version = "2.5.5";
+  version = "2.5.6";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -40,7 +41,7 @@ buildPythonPackage rec {
     owner = "pygame-community";
     repo = "pygame-ce";
     tag = version;
-    hash = "sha256-OWC063N7G8t2ai/Qyz8DwP76BrFve5ZCbLD/mQwVbi4=";
+    hash = "sha256-0DNvAs1E6OhN6wTvbMCDt9YAEFoBZp1r7hI4GSnJUl8=";
     # Unicode files cause different checksums on HFS+ vs. other filesystems
     postFetch = "rm -rf $out/docs/reST";
   };
@@ -71,12 +72,13 @@ buildPythonPackage rec {
     # cython was pinned to fix windows build hangs (pygame-community/pygame-ce/pull/3015)
     substituteInPlace pyproject.toml \
       --replace-fail '"pyproject-metadata!=0.9.1",' '"pyproject-metadata",' \
-      --replace-fail '"meson<=1.7.0",' '"meson",' \
-      --replace-fail '"meson-python<=0.17.1",' '"meson-python",' \
-      --replace-fail '"ninja<=1.12.1",' "" \
-      --replace-fail '"cython<=3.0.11",' '"cython",' \
-      --replace-fail '"sphinx<=8.1.3",' "" \
-      --replace-fail '"sphinx-autoapi<=3.3.2",' ""
+      --replace-fail '"meson<=1.9.1",' '"meson",' \
+      --replace-fail '"meson-python<=0.18.0",' '"meson-python",' \
+      --replace-fail '"ninja<=1.13.0",' "" \
+      --replace-fail '"astroid<4.0.0",' "" \
+      --replace-fail '"cython<=3.1.4",' '"cython",' \
+      --replace-fail '"sphinx<=8.2.3",' "" \
+      --replace-fail '"sphinx-autoapi<=3.6.0",' ""
     substituteInPlace buildconfig/config_{unix,darwin}.py \
       --replace-fail 'from distutils' 'from setuptools._distutils'
     substituteInPlace src_py/sysfont.py \
@@ -109,6 +111,7 @@ buildPythonPackage rec {
     (SDL2_image.override { enableSTB = false; })
     SDL2_mixer
     SDL2_ttf
+    astroid
   ];
 
   nativeCheckInputs = [
