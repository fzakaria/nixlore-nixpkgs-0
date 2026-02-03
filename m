From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prototypejs: set pname and version
Date: Tue, 03 Feb 2026 23:36:34 +0000
Message-ID: <486756.patch.d0ce61aafd3a@nixpkgs.nixlore.dev>
In-Reply-To: <486756@nixpkgs.nixlore.dev>
References: <486756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486756/commits/d0ce61aafd3af74dfa967cb4da07535f7313595e
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prototypejs/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/pr/prototypejs/package.nix b/pkgs/by-name/pr/prototypejs/package.nix
index 9ac7a68943b3..d9db3009327a 100644
--- a/pkgs/by-name/pr/prototypejs/package.nix
+++ b/pkgs/by-name/pr/prototypejs/package.nix
@@ -1,10 +1,10 @@
 { lib, fetchurl, ... }:
-let
+fetchurl (finalAttrs: {
+  pname = "prototype";
   version = "1.7.3.0";
-in
-fetchurl {
-  name = "prototype-${version}.js";
-  url = "https://ajax.googleapis.com/ajax/libs/prototype/${version}/prototype.js";
+  name = "${finalAttrs.pname}-${finalAttrs.version}.js";
+
+  url = "https://ajax.googleapis.com/ajax/libs/prototype/${finalAttrs.version}/prototype.js";
   sha256 = "0q43vvrsb22h4jvavs1gk3v4ps61yx9k85b5n6q9mxivhmxprg26";
 
   meta = {
@@ -21,4 +21,4 @@ fetchurl {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ das_j ];
   };
-}
+})
