From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mypaint: 2.0.1 -> 2.0.1-unstable-2026-09-13
Date: Mon, 07 Dec 2026 01:01:18 +0000
Message-ID: <598533.patch.a027ea52660b@nixpkgs.nixlore.dev>
In-Reply-To: <598533@nixpkgs.nixlore.dev>
References: <598533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598533/commits/a027ea52660bd75376aed6a8e9b51f2d6b5a232c
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ulysses Zhan <UlyssesZhan@gmail.com>
---
 pkgs/by-name/my/mypaint/package.nix | 86 ++++-------------------------
 1 file changed, 11 insertions(+), 75 deletions(-)

diff --git a/pkgs/by-name/my/mypaint/package.nix b/pkgs/by-name/my/mypaint/package.nix
index f8821ac89258..ce4b011ab3c0 100644
--- a/pkgs/by-name/my/mypaint/package.nix
+++ b/pkgs/by-name/my/mypaint/package.nix
@@ -29,89 +29,25 @@ let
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
+    rev = "eeca0701021b7be2cd0fd9f773209c12a22c34ac";
+    hash = "sha256-GE8YjjUP34Bwm56k5a+gxoIJIgaCNZMuwbT9LRL1YLQ=";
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
-  # PyGObject >= 3.51 turns enums without a registered GType into stdlib enums,
-  # which dropped the `value_name` attribute in favour of `name`.
-  # Upstream commits 7e4ec24 and 1a7c622 only live in the still-open backport
-  # PR mypaint/mypaint#1252, and do not apply to the 2.0.1 tarball, where the
-  # affected lines are formatted differently.
-  # https://github.com/NixOS/nixpkgs/issues/447234
-  postPatch = ''
-    substituteInPlace lib/glib.py gui/device.py gui/inputtestwindow.py \
-      --replace-fail .value_name .name
-
-    # SWIG 4.5 no longer provides Python 2 compatibility macros.
-    substituteInPlace lib/tiledsurface.hpp \
-      --replace-fail PyString_FromString PyUnicode_FromString
-  '';
-
   nativeBuildInputs = [
     gettext
     pkg-config
