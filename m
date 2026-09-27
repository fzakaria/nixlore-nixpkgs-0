From: "AI-George AI-Shammas" <ai-georgyo@shamm.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] ocamlPackages.camomile: use OCAMLFIND_DESTDIR
Date: Sun, 27 Sep 2026 07:22:35 +0000
Message-ID: <567354.patch.f44d236a95ec@nixpkgs.nixlore.dev>
In-Reply-To: <567354@nixpkgs.nixlore.dev>
References: <567354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567354/commits/f44d236a95ec690b02ae829c1303b0e6c32e16be
X-GitHub-Login: georgyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't assume that the OCaml library is installed into $out.

Co-Authored-By: Claude Opus 5.5 (1M context) <noreply@anthropic.com>
---
 pkgs/development/ocaml-modules/camomile/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/camomile/default.nix b/pkgs/development/ocaml-modules/camomile/default.nix
index 3bb9677e7442..c8f6cdcd8d42 100644
--- a/pkgs/development/ocaml-modules/camomile/default.nix
+++ b/pkgs/development/ocaml-modules/camomile/default.nix
@@ -33,7 +33,7 @@ let
           '';
 
           postInstall = ''
-            echo "version = \"${version}\"" >> $out/lib/ocaml/${ocaml.version}/site-lib/camomile/META
+            echo "version = \"${version}\"" >> $OCAMLFIND_DESTDIR/camomile/META
           '';
 
         };
