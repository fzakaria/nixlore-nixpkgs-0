From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 095/100] ocamlPackages.prelude: migrate to finalAttrs
Date: Thu, 22 Jan 2026 18:30:47 +0000
Message-ID: <482768.patch.2576582185d6@nixpkgs.nixlore.dev>
In-Reply-To: <482768@nixpkgs.nixlore.dev>
References: <482768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482768/commits/2576582185d62b2ac70fa6df2778f3145cdfa4ec
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/prelude/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/ocaml-modules/prelude/default.nix b/pkgs/development/ocaml-modules/prelude/default.nix
index 06424b840d1a..50f398958b26 100644
--- a/pkgs/development/ocaml-modules/prelude/default.nix
+++ b/pkgs/development/ocaml-modules/prelude/default.nix
@@ -4,7 +4,7 @@
   fetchzip,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "prelude";
   version = "0.5";
 
@@ -12,7 +12,7 @@ buildDunePackage rec {
 
   # upstream git repo is misconfigured and cannot be cloned
   src = fetchzip {
-    url = "https://git.zapashcanon.fr/zapashcanon/prelude/archive/${version}.tar.gz";
+    url = "https://git.zapashcanon.fr/zapashcanon/prelude/archive/${finalAttrs.version}.tar.gz";
     hash = "sha256-lti+q1U/eEasAXo0O5YEu4iw7947V9bdvSHA0IEMS8M=";
   };
 
@@ -22,8 +22,8 @@ buildDunePackage rec {
     description = "Library to enforce good stdlib practices";
     homepage = "https://ocaml.org/p/prelude/";
     downloadPage = "https://git.zapashcanon.fr/zapashcanon/prelude";
-    changelog = "https://git.zapashcanon.fr/zapashcanon/prelude/src/tag/${version}/CHANGES.md";
+    changelog = "https://git.zapashcanon.fr/zapashcanon/prelude/src/tag/${finalAttrs.version}/CHANGES.md";
     license = lib.licenses.agpl3Plus;
     maintainers = [ lib.maintainers.ethancedwards8 ];
   };
-}
+})
