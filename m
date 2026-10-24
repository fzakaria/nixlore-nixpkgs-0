From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] lib/strings/toSentenceCase: partially apply primop
Date: Sat, 24 Oct 2026 03:23:29 +0000
Message-ID: <578148.patch.02f8955bb1c5@nixpkgs.nixlore.dev>
In-Reply-To: <578148@nixpkgs.nixlore.dev>
References: <578148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578148/commits/02f8955bb1c57c0ee4ecfefa7c5173df0c915f4b
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/strings.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/lib/strings.nix b/lib/strings.nix
index fd34c1b0aed1..9e1d0ddeaecd 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -1633,15 +1633,15 @@ rec {
     :::
   */
   toSentenceCase =
+    let
+      getFirstChar = substring 0 1;
+      getLastChar = substring 1 (-1); # -1 takes till the end of the string
+    in
     str:
     if !isString str then
       throw "toSentenceCase does only accepts string values, but got ${typeOf str}"
     else
-      let
-        firstChar = substring 0 1 str;
-        rest = substring 1 (-1) str; # -1 takes till the end of the string
-      in
-      toUpper firstChar + toLower rest;
+      toUpper (getFirstChar str) + toLower (getLastChar str);
 
   /**
     Converts a string to camelCase. Handles snake_case, PascalCase,
