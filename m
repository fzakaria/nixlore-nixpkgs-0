From: "AI-George AI-Shammas" <ai-georgyo@shamm.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] coq-kernel: refer to the dev output of OCaml libraries
Date: Sun, 27 Sep 2026 07:22:38 +0000
Message-ID: <567354.patch.eb70c721ff27@nixpkgs.nixlore.dev>
In-Reply-To: <567354@nixpkgs.nixlore.dev>
References: <567354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567354/commits/eb70c721ff273ddae00fd0332cb41011ce8af00d
X-GitHub-Login: georgyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OCaml libraries may live in the dev output of their package.

Co-Authored-By: Claude Opus 5.5 (1M context) <noreply@anthropic.com>
---
 pkgs/by-name/co/coq-kernel/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/coq-kernel/package.nix b/pkgs/by-name/co/coq-kernel/package.nix
index cd9966c52fd6..c438126a391c 100644
--- a/pkgs/by-name/co/coq-kernel/package.nix
+++ b/pkgs/by-name/co/coq-kernel/package.nix
@@ -82,7 +82,9 @@ let
       {
         name = "OCAMLPATH";
         value = lib.concatStringsSep ":" (
-          map (x: "${x}/lib/ocaml/${coq.ocaml.version}/site-lib/") ([ coq.ocamlPackages.findlib ] ++ packages)
+          map (x: "${lib.getDev x}/lib/ocaml/${coq.ocaml.version}/site-lib/") (
+            [ coq.ocamlPackages.findlib ] ++ packages
+          )
         );
       }
     ];
