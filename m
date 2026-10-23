From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.meson-python: use fetchFromGitHub
Date: Fri, 23 Oct 2026 22:59:09 +0000
Message-ID: <578080.patch.d266ca97545b@nixpkgs.nixlore.dev>
In-Reply-To: <578080@nixpkgs.nixlore.dev>
References: <578080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578080/commits/d266ca97545b277457793d9f81fea7e4d098d4c2
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/meson-python/default.nix           | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/meson-python/default.nix b/pkgs/development/python-modules/meson-python/default.nix
index 5a7bbb6e4fa4..2f26402c1680 100644
--- a/pkgs/development/python-modules/meson-python/default.nix
+++ b/pkgs/development/python-modules/meson-python/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
 
   # build-system, dependencies
   meson,
@@ -21,10 +21,11 @@ buildPythonPackage (finalAttrs: {
   version = "0.22.1";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit (finalAttrs) version;
-    pname = "meson_python";
-    hash = "sha256-UsiGKLDlZxWS3CMGYT+19vNhX9JN7wWbmJTxQ7f5oTk=";
+  src = fetchFromGitHub {
+    owner = "mesonbuild";
+    repo = "meson-python";
+    tag = finalAttrs.version;
+    hash = "sha256-m3CRK1CGuH62/jRCXqUEHSTs1RuogXWnWjutjmz5uF8=";
   };
 
   build-system = [
