From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/14] lib/strings/splitString: partially apply primops
Date: Sat, 24 Oct 2026 03:23:33 +0000
Message-ID: <578148.patch.81610fa0d0cc@nixpkgs.nixlore.dev>
In-Reply-To: <578148@nixpkgs.nixlore.dev>
References: <578148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578148/commits/81610fa0d0cc12b13a6ceb053c73e70a45fcd3a2
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/strings.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/lib/strings.nix b/lib/strings.nix
index 05a3cac3fdb7..b340a92da96a 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -1790,11 +1790,14 @@ rec {
     :::
   */
   splitString =
+    let
+      filterStrings = filter isString;
+    in
     sep:
     let
       escapedSep = escapeRegex (toString sep);
     in
-    s: map (addContextFrom s) (filter isString (split escapedSep (toString s)));
+    s: map (addContextFrom s) (filterStrings (split escapedSep (toString s)));
 
   /**
     Splits a string into substrings based on a predicate that examines adjacent characters.
