From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytestCheckHook: reduce parentheses for -m and -k options
Date: Sat, 19 Jul 2025 11:44:09 +0000
Message-ID: <426649.patch.2655ba7a2ddc@nixpkgs.nixlore.dev>
In-Reply-To: <426649@nixpkgs.nixlore.dev>
References: <426649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426649/commits/2655ba7a2ddc2223848b198b4da2579ef613870d
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `-k` and `-m` options take expressions which can be constructed with
`and`, `or`, `not` and - parentheses. However, an expression like `not
(mark)` seems to be interpreted as the parentheses belonging to the mark
and not to the expression.

Thus, this commit reduces the parentheses used in expression building.
The only case left is when both enabled and disabled items are joined.
Example:

```
(a or b) and not c and not d
```
---
 .../interpreters/python/hooks/pytest-check-hook.sh         | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh b/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh
index 84643a3b50ca..5155007505f2 100644
--- a/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh
@@ -11,11 +11,14 @@ function _pytestIncludeExcludeExpr() {
     local includeString excludeString
     if [[ -n "${includeListRef[*]-}" ]]; then
         # ((element1) or (element2))
-        includeString="(($(concatStringsSep ") or (" "$includeListName")))"
+        includeString="$(concatStringsSep " or " "$includeListName")"
+        if [[ "$includeString" =~ " or " ]]; then
+            includeString="($includeString)"
+        fi
     fi
     if [[ -n "${excludeListRef[*]-}" ]]; then
         # and not (element1) and not (element2)
-        excludeString="${includeString:+ and }not ($(concatStringsSep ") and not (" "$excludeListName"))"
+        excludeString="${includeString:+ and }not $(concatStringsSep " and not " "$excludeListName")"
     fi
     echo "$includeString$excludeString"
 }
