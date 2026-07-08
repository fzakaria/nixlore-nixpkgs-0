From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.pylacrosse: use finalAttrs
Date: Wed, 08 Jul 2026 15:25:25 +0000
Message-ID: <539643.patch.665f5dc24ab4@nixpkgs.nixlore.dev>
In-Reply-To: <539643@nixpkgs.nixlore.dev>
References: <539643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539643/commits/665f5dc24ab4eb9372c743ee3c465dcea2191cc4
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pylacrosse/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pylacrosse/default.nix b/pkgs/development/python-modules/pylacrosse/default.nix
index 763b5ccd018c..efe2d7d7722d 100644
--- a/pkgs/development/python-modules/pylacrosse/default.nix
+++ b/pkgs/development/python-modules/pylacrosse/default.nix
@@ -7,7 +7,7 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pylacrosse";
   version = "0.5";
   format = "setuptools";
@@ -15,13 +15,13 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "hthiery";
     repo = "python-lacrosse";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-z2OlYFFK/+BONg22+Vk0kQQ0KJoQnRkjP7OUS/TVpfI=";
   };
 
   postPatch = ''
     substituteInPlace setup.py \
-      --replace "version = version," "version = '${version}',"
+      --replace "version = version," "version = '${finalAttrs.version}',"
   '';
 
   propagatedBuildInputs = [ pyserial ];
@@ -40,4 +40,4 @@ buildPythonPackage rec {
     license = with lib.licenses; [ lgpl2Plus ];
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
