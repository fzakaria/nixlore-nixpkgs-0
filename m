From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] lib/types: filter for nulls instead of counting them
Date: Thu, 07 May 2026 22:59:02 +0000
Message-ID: <517843.patch.5616d07fe0bb@nixpkgs.nixlore.dev>
In-Reply-To: <517843@nixpkgs.nixlore.dev>
References: <517843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517843/commits/5616d07fe0bb82b2900fabcd94c6ce2b66342035
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index d8afe7415d72..f0e3f282a54a 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -26,7 +26,6 @@ let
     ;
   inherit (lib.lists)
     concatLists
-    count
     elemAt
     filter
     foldl'
@@ -1085,14 +1084,14 @@ rec {
       merge =
         loc: defs:
         let
-          nrNulls = count (def: def.value == null) defs;
+          nulls = filter (def: def.value == null) defs;
         in
-        if nrNulls == length defs then
+        if nulls == [ ] then
+          elemType.merge loc defs
+        else if length nulls == length defs then
           null
-        else if nrNulls != 0 then
-          throw "The option `${showOption loc}` is defined both null and not null, in ${showFiles (getFiles defs)}."
         else
-          elemType.merge loc defs;
+          throw "The option `${showOption loc}` is defined both null and not null, in ${showFiles (getFiles defs)}.";
       emptyValue = {
         value = null;
       };
