From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.shapely: fix python version reporting
Date: Thu, 05 Nov 2026 11:30:49 +0000
Message-ID: <583583.patch.30ce5506898f@nixpkgs.nixlore.dev>
In-Reply-To: <583583@nixpkgs.nixlore.dev>
References: <583583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583583/commits/30ce5506898f3e66358a6b8fda9c71bc05a05784
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/shapely/default.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/shapely/default.nix b/pkgs/development/python-modules/shapely/default.nix
index f25b55a6fdd0..260de87960b7 100644
--- a/pkgs/development/python-modules/shapely/default.nix
+++ b/pkgs/development/python-modules/shapely/default.nix
@@ -4,7 +4,6 @@
   buildPythonPackage,
   fetchFromGitHub,
   pytestCheckHook,
-  pyprojectVersionPatchHook,
 
   # build deps
   cython,
@@ -29,10 +28,15 @@ buildPythonPackage rec {
     hash = "sha256-ddBbNAahYK1/+VtCYVqjrhOfRAtZERv7axTHrYlYBfA=";
   };
 
-  nativeBuildInputs = [
-    pyprojectVersionPatchHook
-    pkg-config
-  ];
+  # Add missing version file; shapely reports unknown version otherwise
+  postPatch = ''
+    cat > _version.py <<EOF
+    __version__ = "${version}"
+    __git_version__ = "${src.tag}"
+    EOF
+  '';
+
+  nativeBuildInputs = [ pkg-config ];
 
   build-system = [
     meson-python
