From: "Jeff Huffman" <tejing@tejing.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.strings.escapeNixIdentifier: escape nix keywords
Date: Fri, 22 Aug 2025 00:28:22 +0000
Message-ID: <435724.patch.6c740e004a9d@nixpkgs.nixlore.dev>
In-Reply-To: <435724@nixpkgs.nixlore.dev>
References: <435724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435724/commits/6c740e004a9d6d331e607e287f2eaae584e838ef
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/strings.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/lib/strings.nix b/lib/strings.nix
index 359e1a4cd8db..8e19f54f1c3c 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -1403,8 +1403,15 @@ rec {
   */
   escapeNixIdentifier =
     s:
-    # Regex from https://github.com/NixOS/nix/blob/d048577909e383439c2549e849c5c2f2016c997e/src/libexpr/lexer.l#L91
-    if match "[a-zA-Z_][a-zA-Z0-9_'-]*" s != null then s else escapeNixString s;
+    if
+      # Regex from https://github.com/NixOS/nix/blob/d048577909e383439c2549e849c5c2f2016c997e/src/libexpr/lexer.l#L91
+      match "[a-zA-Z_][a-zA-Z0-9_'-]*" s != null
+      # Keywords from https://github.com/NixOS/nix/blob/d7612f350fc3201635f64a2398c1ef99cc3d0244/src/libexpr/lexer.l#L113-L122
+      && match "if|then|else|assert|with|let|in|rec|inherit|or" s == null
+    then
+      s
+    else
+      escapeNixString s;
 
   /**
     Escapes a string `s` such that it is safe to include verbatim in an XML
