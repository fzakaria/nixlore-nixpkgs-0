From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] lib.sources.fromSourceAttributes: don't filter if no conditions passed
Date: Sat, 27 Jun 2026 21:55:31 +0000
Message-ID: <536129.patch.14234b49baef@nixpkgs.nixlore.dev>
In-Reply-To: <536129@nixpkgs.nixlore.dev>
References: <536129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536129/commits/14234b49baef942c75b582d3f8fca7aa75d50eee
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/sources.nix | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/lib/sources.nix b/lib/sources.nix
index 48e141baa0e3..9846e9c586f7 100644
--- a/lib/sources.nix
+++ b/lib/sources.nix
@@ -146,13 +146,13 @@ let
     {
       # A path or cleanSourceWith result to filter and/or rename.
       src,
-      # Optional with default value: constant true (include everything)
+      # Optional with default value of null (include everything)
       # The function will be combined with the && operator such
       # that src.filter is called lazily.
       # For implementing a filter, see
       # https://nixos.org/nix/manual/#builtin-filterSource
       # Type: A function (Path -> Type -> Bool)
-      filter ? _path: _type: true,
+      filter ? null,
       # Optional name to use as part of the store path.
       # This defaults to `src.name` or otherwise `"source"`.
       name ? null,
@@ -163,7 +163,12 @@ let
     fromSourceAttributes {
       inherit (orig) origSrc;
       filter =
-        if orig.filter == null then filter else path: type: filter path type && orig.filter path type;
+        if orig.filter == null then
+          filter
+        else if filter == null then
+          orig.filter
+        else
+          path: type: filter path type && orig.filter path type;
       name = if name != null then name else orig.name;
     };
 
@@ -438,9 +443,13 @@ let
     }:
     {
       _isLibCleanSourceWith = true;
-      inherit origSrc filter name;
+      inherit origSrc name;
+      # preserve outside checks, since a filter of null looks odd for
+      # comparisons
+      filter = if filter == null then _: _: true else filter;
       outPath = path {
-        inherit filter name;
+        inherit name;
+        ${if filter != null then "filter" else null} = filter;
         path = origSrc;
       };
     };
