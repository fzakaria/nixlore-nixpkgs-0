From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lib.types.either: Make impossible value a warning for now
Date: Mon, 01 Sep 2025 13:35:23 +0000
Message-ID: <439189.patch.32c772a092b6@nixpkgs.nixlore.dev>
In-Reply-To: <439189@nixpkgs.nixlore.dev>
References: <439189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439189/commits/32c772a092b608450806aaadce75a62cbcf9f88a
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This helps users fix their code.
Found in https://github.com/NixOS/nixpkgs/issues/438459
A nicer fix for the freeformType comes in the next commit.
---
 lib/types.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/lib/types.nix b/lib/types.nix
index 6b51f9254a00..159e0e26b26f 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -1453,7 +1453,14 @@ let
                       headError = {
                         message = "The option `${showOption loc}` is neither a value of type `${t1.description}` nor `${t2.description}`, Definition values: ${showDefs defs}";
                       };
-                      value = abort "(t.merge.v2 defs).value must only be accessed when `.headError == null`. This is a bug in code that consumes a module system type.";
+                      value =
+                        # TODO (after 25.11): Make this an error
+                        lib.warn
+                          "while accessing option ${showOption loc}: (t.merge.v2 defs).value must only be accessed when `.headError == null`. This is a bug in code that use the module system type interface incorrectly. This will be an error after Nixpkgs 25.11."
+                          mergeOneOption
+                          loc
+                          defs;
+                      #
                     };
               in
               checkedAndMerged;
