From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.librt: adopt, convert to lambda style
Date: Wed, 08 Apr 2026 21:27:58 +0000
Message-ID: <508073.patch.ed90fdd66d5e@nixpkgs.nixlore.dev>
In-Reply-To: <508073@nixpkgs.nixlore.dev>
References: <508073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508073/commits/ed90fdd66d5e5dc26eaa689c70939faf694a93b7
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/librt/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/librt/default.nix b/pkgs/development/python-modules/librt/default.nix
index 85109b655aed..1afe15600d3a 100644
--- a/pkgs/development/python-modules/librt/default.nix
+++ b/pkgs/development/python-modules/librt/default.nix
@@ -8,7 +8,7 @@
   pytest,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "librt";
   version = "0.9.0";
   pyproject = true;
@@ -16,7 +16,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "mypyc";
     repo = "librt";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-RZGaOq8hmkwekCs1fKshDrx3vmHdJl/wI3IO9ZLH5rc=";
   };
 
@@ -49,6 +49,6 @@ buildPythonPackage rec {
     description = "Mypyc runtime library";
     homepage = "https://github.com/mypyc/librt";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ attila ];
   };
-}
+})
