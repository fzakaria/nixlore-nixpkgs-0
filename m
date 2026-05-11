From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/17] lib.strings.normalizePath: use our hasSuffix optimization
Date: Mon, 11 May 2026 17:27:39 +0000
Message-ID: <519085.patch.28a5dc3806d2@nixpkgs.nixlore.dev>
In-Reply-To: <519085@nixpkgs.nixlore.dev>
References: <519085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519085/commits/28a5dc3806d241582006e182d401714f59de7597
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/strings.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/lib/strings.nix b/lib/strings.nix
index e1c360fc151f..0db098662787 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -729,13 +729,18 @@ rec {
     :::
   */
   normalizePath =
+    let
+      startsWithSlash = hasSuffix "/";
+    in
     s:
     if isPath s then
       throw ''
         lib.strings.normalizePath: The argument (${toString s}) is a path value, but only strings are supported.
             Path values are always normalised in Nix, so there's no need to call this function on them.''
     else
-      builtins.foldl' (x: y: if y == "/" && hasSuffix "/" x then x else x + y) "" (stringToCharacters s);
+      builtins.foldl' (x: y: if y == "/" && startsWithSlash x then x else x + y) "" (
+        stringToCharacters s
+      );
 
   /**
     Depending on the boolean `cond`, return either the given string
