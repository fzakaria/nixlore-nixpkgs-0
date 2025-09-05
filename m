From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lib/types: either allow unchecked values again
Date: Fri, 05 Sep 2025 16:02:34 +0000
Message-ID: <440459.patch.8a5c4598d8cb@nixpkgs.nixlore.dev>
In-Reply-To: <440459@nixpkgs.nixlore.dev>
References: <440459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440459/commits/8a5c4598d8cbd0ea57bd37e0cd5141e7f3984b67
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes a slight regression of the either type
Where it allowed access to any value when used in freeformType
---
 lib/types.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/lib/types.nix b/lib/types.nix
index 6b51f9254a00..c7136de7f2a6 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -1453,7 +1453,12 @@ let
                       headError = {
                         message = "The option `${showOption loc}` is neither a value of type `${t1.description}` nor `${t2.description}`, Definition values: ${showDefs defs}";
                       };
-                      value = abort "(t.merge.v2 defs).value must only be accessed when `.headError == null`. This is a bug in code that consumes a module system type.";
+                      value = lib.warn ''
+                        One or more definitions did not pass the type-check of the 'either' type.
+                        ${headError.message}
+                        If `either`, `oneOf` or similar is used in freeformType, ensure that it is preceded by an 'attrsOf' such as: `freeformType = types.attrsOf (types.either t1 t2)`.
+                        Otherwise consider using the correct type for the option `${showOption loc}`.  This will be an error in Nixpkgs 26.06.
+                      '' (mergeOneOption loc defs);
                     };
               in
               checkedAndMerged;
