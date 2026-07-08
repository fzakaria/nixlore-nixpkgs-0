From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.pylacrosse: 0.4 -> 0.5
Date: Wed, 08 Jul 2026 15:25:24 +0000
Message-ID: <539643.patch.a35f08fdf199@nixpkgs.nixlore.dev>
In-Reply-To: <539643@nixpkgs.nixlore.dev>
References: <539643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539643/commits/a35f08fdf199cef10cbb8a056e6b3172097795e7
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pylacrosse/default.nix           | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/pylacrosse/default.nix b/pkgs/development/python-modules/pylacrosse/default.nix
index 7f66f68fee2d..763b5ccd018c 100644
--- a/pkgs/development/python-modules/pylacrosse/default.nix
+++ b/pkgs/development/python-modules/pylacrosse/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch2,
   mock,
   pyserial,
   pytestCheckHook,
@@ -10,24 +9,16 @@
 
 buildPythonPackage rec {
   pname = "pylacrosse";
-  version = "0.4";
+  version = "0.5";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "hthiery";
     repo = "python-lacrosse";
     tag = version;
-    hash = "sha256-jrkehoPLYbutDfxMBO/vlx4nMylTNs/gtvoBTFHFsDw=";
+    hash = "sha256-z2OlYFFK/+BONg22+Vk0kQQ0KJoQnRkjP7OUS/TVpfI=";
   };
 
-  patches = [
-    # Migrate to pytest, https://github.com/hthiery/python-lacrosse/pull/17
-    (fetchpatch2 {
-      url = "https://github.com/hthiery/python-lacrosse/commit/cc2623c667bc252360a9b5ccb4fc05296cf23d9c.patch?full_index=1";
-      hash = "sha256-LKryLnXMKj1lVClneyHNVOWM5KPPhOGy0/FX/7Qy/jU=";
-    })
-  ];
-
   postPatch = ''
     substituteInPlace setup.py \
       --replace "version = version," "version = '${version}',"
