From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.miniaudio: use finalAttrs
Date: Wed, 11 Nov 2026 18:07:25 +0000
Message-ID: <586832.patch.c388565f8702@nixpkgs.nixlore.dev>
In-Reply-To: <586832@nixpkgs.nixlore.dev>
References: <586832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586832/commits/c388565f87027ed0567dd2e5e2df90d80b0dcfbe
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/miniaudio/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/miniaudio/default.nix b/pkgs/development/python-modules/miniaudio/default.nix
index cc30ac021b4a..19f1e9e8a8fa 100644
--- a/pkgs/development/python-modules/miniaudio/default.nix
+++ b/pkgs/development/python-modules/miniaudio/default.nix
@@ -7,7 +7,7 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "miniaudio";
   version = "1.73";
   pyproject = true;
@@ -15,7 +15,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "irmen";
     repo = "pyminiaudio";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-hev6EUpW2rKHCxl0cYEpWqTjDVPsFN+fCYRgWLPGoxM=";
   };
 
@@ -31,10 +31,10 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "miniaudio" ];
 
   meta = {
-    changelog = "https://github.com/irmen/pyminiaudio/releases/tag/v${version}";
+    changelog = "https://github.com/irmen/pyminiaudio/releases/tag/${finalAttrs.src.tag}";
     description = "Python bindings for the miniaudio library and its decoders";
     homepage = "https://github.com/irmen/pyminiaudio";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ dotlambda ];
   };
-}
+})
