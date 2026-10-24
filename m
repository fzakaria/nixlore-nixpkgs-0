From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/14] lib/strings/escapeNixIdentifier: partially apply primops
Date: Sat, 24 Oct 2026 03:23:28 +0000
Message-ID: <578148.patch.7d5973a9b0fc@nixpkgs.nixlore.dev>
In-Reply-To: <578148@nixpkgs.nixlore.dev>
References: <578148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578148/commits/7d5973a9b0fcb38164240221f2ddb76d1711a3fa
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/strings.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/lib/strings.nix b/lib/strings.nix
index c51a41af0662..fd34c1b0aed1 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -1515,13 +1515,10 @@ rec {
         "then"
         "with"
       ];
+      # Regex from https://github.com/NixOS/nix/blob/d048577909e383439c2549e849c5c2f2016c997e/src/libexpr/lexer.l#L91
+      matchIdentifier = match "[a-zA-Z_][a-zA-Z0-9_'-]*";
     in
-    s:
-    # Regex from https://github.com/NixOS/nix/blob/d048577909e383439c2549e849c5c2f2016c997e/src/libexpr/lexer.l#L91
-    if (match "[a-zA-Z_][a-zA-Z0-9_'-]*" s != null) && (!elem s nixKeywords) then
-      s
-    else
-      escapeNixString s;
+    s: if matchIdentifier s != null && !elem s nixKeywords then s else escapeNixString s;
 
   /**
     Escapes a string `s` such that it is safe to include verbatim in an XML
