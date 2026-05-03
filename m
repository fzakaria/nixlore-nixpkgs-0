From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/20] ocamlPackages.sedlex: fix changelog
Date: Sun, 03 May 2026 09:51:01 +0000
Message-ID: <516067.patch.23aab6d65464@nixpkgs.nixlore.dev>
In-Reply-To: <516067@nixpkgs.nixlore.dev>
References: <516067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516067/commits/23aab6d65464e7d5a2de669b3ee087c77337765e
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upstream switched from txt to Markdown between 3.0 and 3.1
---
 pkgs/development/ocaml-modules/sedlex/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/sedlex/default.nix b/pkgs/development/ocaml-modules/sedlex/default.nix
index 6b95fde03bf5..34fe3b8cdead 100644
--- a/pkgs/development/ocaml-modules/sedlex/default.nix
+++ b/pkgs/development/ocaml-modules/sedlex/default.nix
@@ -79,7 +79,9 @@ buildDunePackage (finalAttrs: {
 
   meta = {
     homepage = "https://github.com/ocaml-community/sedlex";
-    changelog = "https://github.com/ocaml-community/sedlex/raw/v${finalAttrs.version}/CHANGES";
+    changelog =
+      "https://github.com/ocaml-community/sedlex/blob/v${finalAttrs.version}/CHANGES"
+      + lib.optionalString (lib.versionAtLeast finalAttrs.version "3.1") ".md";
     description = "OCaml lexer generator for Unicode";
     license = lib.licenses.mit;
     maintainers = [ ];
