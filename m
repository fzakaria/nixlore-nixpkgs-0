From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] lib/modules: Clarify variable names in suggestions logic
Date: Fri, 12 Sep 2025 03:35:49 +0000
Message-ID: <442263.patch.60072f71ab65@nixpkgs.nixlore.dev>
In-Reply-To: <442263@nixpkgs.nixlore.dev>
References: <442263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442263/commits/60072f71ab6538da55ce1fc20cad23b8e653953e
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix | 33 ++++++++++++++++++---------------
 1 file changed, 18 insertions(+), 15 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 6ae8f90ee8f3..912d609ba62c 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -313,35 +313,38 @@ let
                     "while evaluating the error message for definitions for `${optText}', which is an option that does not exist"
                     (addErrorContext "while evaluating a definition from `${firstDef.file}'" (showDefs [ firstDef ]));
 
-                prefix' = init (prefix ++ firstDef.prefix);
-                # In submodules, prefix is absolute, but options and most variables are relative to the submodule prefix.
-                lookupPath = init firstDef.prefix;
-                adj = attrNames (attrByPath lookupPath { } options);
-                adj' = if lookupPath == [ ] then remove "_module" adj else adj;
-                invalidOptName = last firstDef.prefix;
+                # absInvalidOptionParent is absolute; other variables are relative to the submodule prefix
+                absInvalidOptionParent = init (prefix ++ firstDef.prefix);
+                invalidOptionParent = init firstDef.prefix;
+                siblingOptionNames = attrNames (attrByPath invalidOptionParent { } options);
+                candidateNames =
+                  if invalidOptionParent == [ ] then remove "_module" siblingOptionNames else siblingOptionNames;
+                invalidOptionName = last firstDef.prefix;
                 # For small option sets, check all; for large sets, only check distance ≤ 2
                 suggestions =
-                  if length adj' < 100 then
-                    pipe adj' [
-                      (sortOn (levenshtein invalidOptName))
+                  if length candidateNames < 100 then
+                    pipe candidateNames [
+                      (sortOn (levenshtein invalidOptionName))
                       (take 3)
                     ]
                   else
-                    pipe adj' [
+                    pipe candidateNames [
                       # levenshteinAtMost is only fast for distance ≤ 2
-                      (filter (levenshteinAtMost 2 invalidOptName))
-                      (sortOn (levenshtein invalidOptName))
+                      (filter (levenshteinAtMost 2 invalidOptionName))
+                      (sortOn (levenshtein invalidOptionName))
                       (take 3)
                     ];
                 suggestion =
                   if suggestions == [ ] then
                     ""
                   else if length suggestions == 1 then
-                    "\n\nDid you mean `${showOption (prefix' ++ [ (head suggestions) ])}'?"
+                    "\n\nDid you mean `${showOption (absInvalidOptionParent ++ [ (head suggestions) ])}'?"
                   else
                     "\n\nDid you mean ${
-                      concatStringsSep ", " (map (s: "`${showOption (prefix' ++ [ s ])}'") (init suggestions))
-                    } or `${showOption (prefix' ++ [ (last suggestions) ])}'?";
+                      concatStringsSep ", " (
+                        map (s: "`${showOption (absInvalidOptionParent ++ [ s ])}'") (init suggestions)
+                      )
+                    } or `${showOption (absInvalidOptionParent ++ [ (last suggestions) ])}'?";
               in
               "The option `${optText}' does not exist. Definition values:${defText}${suggestion}";
           in
