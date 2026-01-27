From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/38] ocamlPackages.gendarme: 0.3 -> 0.4; refactor & add ngi team
Date: Tue, 27 Jan 2026 15:20:08 +0000
Message-ID: <484408.patch.0520c5d8d7f1@nixpkgs.nixlore.dev>
In-Reply-To: <484408@nixpkgs.nixlore.dev>
References: <484408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484408/commits/0520c5d8d7f1d3081d4b0e5fe45d711d68de0b11
X-GitHub-Login: eureka-cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/gendarme/default.nix          | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/ocaml-modules/gendarme/default.nix b/pkgs/development/ocaml-modules/gendarme/default.nix
index ae5345407847..4237823a2797 100644
--- a/pkgs/development/ocaml-modules/gendarme/default.nix
+++ b/pkgs/development/ocaml-modules/gendarme/default.nix
@@ -4,24 +4,25 @@
   fetchFromGitHub,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "gendarme";
-  version = "0.3";
+  version = "0.4";
 
-  minimalOCamlVersion = "4.08";
+  minimalOCamlVersion = "4.13";
 
   src = fetchFromGitHub {
     owner = "bensmrs";
     repo = "gendarme";
-    tag = version;
-    hash = "sha256-GWWAbYevd74YYRpyUjEI4rtzuXGZPp4Wa4uUqD6D7l8=";
+    tag = finalAttrs.version;
+    hash = "sha256-yiHBAhnWYntv+5fKG7Sa1RqsnvWIsW0YDqp+uAzpg/s=";
   };
 
   meta = {
     description = "Marshalling library for OCaml";
     homepage = "https://github.com/bensmrs/gendarme";
-    changelog = "https://github.com/bensmrs/gendarme/releases/tag/${version}";
+    changelog = "https://github.com/bensmrs/gendarme/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.ethancedwards8 ];
+    maintainers = with lib.maintainers; [ ethancedwards8 ];
+    teams = with lib.teams; [ ngi ];
   };
-}
+})
