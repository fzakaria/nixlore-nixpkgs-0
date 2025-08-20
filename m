From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bzip3: 1.5.2 -> 1.5.3
Date: Wed, 20 Aug 2025 19:12:33 +0000
Message-ID: <435363.patch.8f274b953616@nixpkgs.nixlore.dev>
In-Reply-To: <435363@nixpkgs.nixlore.dev>
References: <435363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435363/commits/8f274b9536163cec964d320431c4c74d51c93be3
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/iczelia/bzip3/compare/1.5.2...1.5.3

Changelog: https://github.com/iczelia/bzip3/blob/1.5.3/NEWS
---
 pkgs/tools/compression/bzip3/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/compression/bzip3/default.nix b/pkgs/tools/compression/bzip3/default.nix
index 9447ee19fb5b..e70cb63a5a95 100644
--- a/pkgs/tools/compression/bzip3/default.nix
+++ b/pkgs/tools/compression/bzip3/default.nix
@@ -9,7 +9,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bzip3";
-  version = "1.5.2";
+  version = "1.5.3";
 
   outputs = [
     "bin"
@@ -18,10 +18,10 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   src = fetchFromGitHub {
-    owner = "kspalaiologos";
+    owner = "iczelia";
     repo = "bzip3";
-    rev = finalAttrs.version;
-    hash = "sha256-mu95ZYkD0isDuHdHcU4zhWxCTlaYXoM85j76IGwVAak=";
+    tag = finalAttrs.version;
+    hash = "sha256-SOouMUctxsAJdkt84rJBaCbK23GKmXRH9nVgGdDodsk=";
   };
 
   postPatch = ''
@@ -46,8 +46,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Better and stronger spiritual successor to BZip2";
-    homepage = "https://github.com/kspalaiologos/bzip3";
-    changelog = "https://github.com/kspalaiologos/bzip3/blob/${finalAttrs.src.rev}/NEWS";
+    homepage = "https://github.com/iczelia/bzip3";
+    changelog = "https://github.com/iczelia/bzip3/blob/${finalAttrs.src.tag}/NEWS";
     license = lib.licenses.lgpl3Plus;
     maintainers = with lib.maintainers; [ dotlambda ];
     pkgConfigModules = [ "bzip3" ];
