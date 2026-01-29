From: "Reylak" <ANGULO18112008@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] poezio: 0.14 -> 0.15.1
Date: Thu, 29 Jan 2026 00:34:16 +0000
Message-ID: <484918.patch.652ea0400db8@nixpkgs.nixlore.dev>
In-Reply-To: <484918@nixpkgs.nixlore.dev>
References: <484918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484918/commits/652ea0400db82d82b0373947a3b910450f045fa7
X-GitHub-Login: Reylak-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/poezio/package.nix | 23 ++++++++++-------------
 1 file changed, 10 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/po/poezio/package.nix b/pkgs/by-name/po/poezio/package.nix
index 846af28d28db..c6e40253e810 100644
--- a/pkgs/by-name/po/poezio/package.nix
+++ b/pkgs/by-name/po/poezio/package.nix
@@ -1,21 +1,20 @@
 {
   lib,
-  fetchFromGitea,
+  fetchFromCodeberg,
   pkg-config,
   python3,
 }:
 
-python3.pkgs.buildPythonApplication rec {
+python3.pkgs.buildPythonApplication (finallAttrs {
   pname = "poezio";
-  version = "0.14";
+  version = "0.15.1";
   pyproject = true;
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "poezio";
     repo = "poezio";
-    rev = "v${version}";
-    hash = "sha256-sk+8r+a0CcoB0RidqnE7hJUgt/xvN/MCJMkxiquvdJc=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-v9PpPghHf0Yi5JpK98+i2EAmohSXOhUyhY+duhICtnY=";
   };
 
   nativeBuildInputs = [ pkg-config ];
@@ -23,16 +22,13 @@ python3.pkgs.buildPythonApplication rec {
 
   dependencies = with python3.pkgs; [
     aiodns
-    cffi
-    mpd2
-    potr
     pyasn1
     pyasn1-modules
     pycares
     pyinotify
     setuptools
     slixmpp
-    typing-extensions
+    sphinx
   ];
 
   nativeCheckInputs = with python3.pkgs; [
@@ -51,7 +47,8 @@ python3.pkgs.buildPythonApplication rec {
   meta = {
     description = "Free console XMPP client";
     homepage = "https://poez.io";
-    changelog = "https://codeberg.org/poezio/poezio/src/tag/v${version}/CHANGELOG";
+    changelog = "https://codeberg.org/poezio/poezio/src/tag/${src.tag}/CHANGELOG";
     license = lib.licenses.zlib;
+    maintainers = with lib.maintainers; [ reylak ];
   };
-}
+})
