From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/87] ocamlPackages.integers_stubs_js: migrate to finalAttrs
Date: Thu, 22 Jan 2026 15:30:39 +0000
Message-ID: <482714.patch.cb7bf20c40eb@nixpkgs.nixlore.dev>
In-Reply-To: <482714@nixpkgs.nixlore.dev>
References: <482714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482714/commits/cb7bf20c40ebb43f6798689ad9f127a545958be2
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/integers_stubs_js/default.nix        | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/ocaml-modules/integers_stubs_js/default.nix b/pkgs/development/ocaml-modules/integers_stubs_js/default.nix
index 1ab3dbb25407..1213a0125794 100644
--- a/pkgs/development/ocaml-modules/integers_stubs_js/default.nix
+++ b/pkgs/development/ocaml-modules/integers_stubs_js/default.nix
@@ -5,7 +5,7 @@
   zarith_stubs_js ? null,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "integers_stubs_js";
   version = "1.0";
 
@@ -14,8 +14,8 @@ buildDunePackage rec {
 
   src = fetchFromGitHub {
     owner = "o1-labs";
-    repo = pname;
-    rev = version;
+    repo = "integers_stubs_js";
+    rev = finalAttrs.version;
     sha256 = "sha256-lg5cX9/LQlVmR42XcI17b6KaatnFO2L9A9ZXfID8mTY=";
   };
 
@@ -26,6 +26,6 @@ buildDunePackage rec {
     description = "Javascript stubs for the integers library in js_of_ocaml";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ bezmuth ];
-    inherit (src.meta) homepage;
+    inherit ((finalAttrs.src.meta)) homepage;
   };
-}
+})
