From: =?utf-8?b?KOKXleG0peKXlSk=?= <ratson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter: fix evaluation error
Date: Thu, 30 Jul 2026 14:24:12 +0000
Message-ID: <547420.patch.1170af5687be@nixpkgs.nixlore.dev>
In-Reply-To: <547420@nixpkgs.nixlore.dev>
References: <547420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547420/commits/1170af5687beb24759f8ca0d3dc8a97e00c09d2b
X-GitHub-Login: ratson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This cause `error: expected a list but found a string: "_"`, which is introduced in https://github.com/NixOS/nixpkgs/pull/543869.

`replaceHyphens = lib.strings.replaceStrings [ "-" ] "_";` should be `replaceHyphens = lib.strings.replaceStrings [ "-" ] [ "_" ];`
---
 pkgs/by-name/tr/tree-sitter/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/tr/tree-sitter/package.nix b/pkgs/by-name/tr/tree-sitter/package.nix
index 4c122fb6b903..93bdd88927ae 100644
--- a/pkgs/by-name/tr/tree-sitter/package.nix
+++ b/pkgs/by-name/tr/tree-sitter/package.nix
@@ -82,7 +82,7 @@ let
 
   removeTreesitterPrefix = lib.strings.removePrefix "tree-sitter-";
   removeGrammarSuffix = lib.strings.removeSuffix "-grammar";
-  replaceHyphens = lib.strings.replaceStrings [ "-" ] "_";
+  replaceHyphens = lib.strings.replaceStrings [ "-" ] [ "_" ];
 
   mkGrammarLinkFarm =
     grammars:
