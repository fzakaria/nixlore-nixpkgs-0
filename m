From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mypaint: 2.0.1 -> 2.0.1-unstable-2026-09-13
Date: Mon, 07 Dec 2026 01:01:18 +0000
Message-ID: <598533.patch.2e0bd34673fa@nixpkgs.nixlore.dev>
In-Reply-To: <598533@nixpkgs.nixlore.dev>
References: <598533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598533/commits/2e0bd34673fac5fe5738c029edb3864a84ecd07e
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ulysses Zhan <UlyssesZhan@gmail.com>
---
 pkgs/by-name/my/mypaint/package.nix | 89 +++++++++--------------------
 1 file changed, 28 insertions(+), 61 deletions(-)

diff --git a/pkgs/by-name/my/mypaint/package.nix b/pkgs/by-name/my/mypaint/package.nix
index c8694de75e96..5d854a6ecdd0 100644
--- a/pkgs/by-name/my/mypaint/package.nix
+++ b/pkgs/by-name/my/mypaint/package.nix
@@ -29,74 +29,25 @@ let
 in
 buildPythonApplication (finalAttrs: {
   pname = "mypaint";
-  version = "2.0.1";
+  # Use unstable for the following fixes:
+  # Fix setuptools issue: https://github.com/mypaint/mypaint/pull/1183
+  # Fix Python 3.11 compatibility: https://github.com/mypaint/mypaint/pull/1193
+  # Fix drag-n-drop file opening: https://github.com/mypaint/mypaint/commit/66b2ba98bd953afa73d0d6ac71040b14a4ea266b
+  # Fix crash with locked layer, Fix crash with hcy wheel masking: https://github.com/mypaint/mypaint/pull/1235
+  # Fix numpy deprecation: https://github.com/mypaint/mypaint/pull/1259, https://github.com/mypaint/mypaint/pull/1300
+  # Fix startup with PyGObject >= 3.51: https://github.com/mypaint/mypaint/pull/1252
+  # Fix compatibility with SWIG >= 4.5: https://github.com/mypaint/mypaint/pull/1331
+  version = "2.0.1-unstable-2026-09-13";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "mypaint";
     repo = "mypaint";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-rVKcxzWZRLcuxK8xRyRgvitXAh4uOEyqHswLeTdA2Mk=";
+    rev = "fb6f7d6b12238d125294496b105f5f36e658bc61";
+    hash = "sha256-LOp20F+bJvi+zCfCgzxWJJy2ufjfUNlbNCDJwtTqz9w=";
     fetchSubmodules = true;
   };
 
-  patches = [
-    # Fix build due to setuptools issue.
-    # https://github.com/mypaint/mypaint/pull/1183
-    (fetchpatch {
-      url = "https://github.com/mypaint/mypaint/commit/423950bec96d6057eac70442de577364d784a847.patch";
-      hash = "sha256-OxJJOi20bFMRibL59zx6svtMrkgeMYyEvbdSXbZHqpc=";
-    })
-    # https://github.com/mypaint/mypaint/pull/1193
-    (fetchpatch {
-      name = "python-3.11-compatibility.patch";
-      url = "https://github.com/mypaint/mypaint/commit/032a155b72f2b021f66a994050d83f07342d04af.patch";
-      hash = "sha256-EI4WJbpZrCtFMKd6QdXlWpRpIHi37gJffDjclzTLaLc=";
-    })
-    # Fix drag-n-drop file opening
-    (fetchpatch {
-      url = "https://github.com/mypaint/mypaint/commit/66b2ba98bd953afa73d0d6ac71040b14a4ea266b.patch";
-      hash = "sha256-4AWXD/JMpNA5otl2ad1ZLVPW49pycuOXGcgfzvj0XEE=";
-    })
-    # Fix crash with locked layer
-    (fetchpatch {
-      url = "https://github.com/mypaint/mypaint/commit/0b720f8867f18acccc8e6ec770a9cc494aa81dcf.patch";
-      hash = "sha256-ahYeERiMLA8yKIXQota6/ApAbOW0XwsHO2JkEEMm1Ow=";
-    })
-    # Refactoring for the following patch to apply.
-    (fetchpatch {
-      url = "https://github.com/mypaint/mypaint/commit/d7d2496401a112a178d5fa2e491f0cc7537d24cd.patch";
-      hash = "sha256-dIW6qWqY96+bsUDQQtGtjENvypnh//Ep3xW+wooCJ14=";
-      includes = [
-        "gui/colors/hcywheel.py"
-      ];
-    })
-    # Fix crash with hcy wheel masking
-    (fetchpatch {
-      url = "https://github.com/mypaint/mypaint/commit/5496b1cd1113fcd46230d87760b7e6b51cc747bc.patch";
-      hash = "sha256-h+sE1LW04xDU2rofH5KqXsY1M0jacfBNBC+Zb0i6y1w=";
-    })
-    # Format source so the later patches apply
-    (fetchpatch {
-      url = "https://github.com/mypaint/mypaint/commit/69d1d553034a31c0a466050a4acb323787dd04e6.patch";
-      hash = "sha256-nziaPgfZRzPUvQEyQUM4FQbasHLFFT88H8qucbYI0pA=";
-      includes = [
-        "lib/strokemap.py"
-        "lib/stroke.py"
-      ];
-    })
-    # Fix numpy deprecation
-    (fetchpatch {
-      url = "https://github.com/mypaint/mypaint/commit/2a92b6baf452aba2cff3cc0a7782b301da3933d7.patch";
-      hash = "sha256-IkzdrA3pmeiihDOMzqIfc3uDd/wO3cI6dT+cVVhaQcI=";
-    })
-    # Fix numpy deprecation
-    (fetchpatch {
-      url = "https://github.com/mypaint/mypaint/commit/ab017e073e83a4930a0fb09608682bf4b7ab1874.patch";
-      hash = "sha256-7OFqH75/gJYRJ1vROUDIkUqoBowAolBYQ5anWtp228o=";
-    })
-  ];
-
   nativeBuildInputs = [
     gettext
     pkg-config
@@ -110,7 +61,7 @@ buildPythonApplication (finalAttrs: {
   buildInputs = [
     gtk3
     gdk-pixbuf
-    libmypaint
+    finalAttrs.passthru.libmypaint
     mypaint-brushes
     json_c
     lcms2
@@ -167,6 +118,22 @@ buildPythonApplication (finalAttrs: {
       --replace-fail "Exec=mypaint-ora-thumbnailer" "Exec=$out/bin/mypaint-ora-thumbnailer"
   '';
 
+  # Unstable mypaint requires libmypaint 2.x, which is not released yet.
+  passthru.libmypaint = libmypaint.overrideAttrs {
+    version = "1.6.1-unstable-2026-04-14";
+    src = fetchFromGitHub {
+      owner = "mypaint";
+      repo = "libmypaint";
+      rev = "d5a88fbe6649d5ec776bc42ec8c1f4bb29d7fd7f";
+      hash = "sha256-6qvhMMm6Q07JHp1xzTpAlohatwOIVRwRhQnGYsX5Eus=";
+    };
+    # The original patch for gettext does not apply in the unstable src.
+    patches = [ ];
+    postPatch = ''
+      substituteInPlace configure.ac --replace-fail '  AM_GLIB_GNU_GETTEXT' 'AM_GNU_GETTEXT([external])'
+    '';
+  };
+
   meta = {
     description = "Graphics application for digital painters";
     homepage = "http://mypaint.org/";
