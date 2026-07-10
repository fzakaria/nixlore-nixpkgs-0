From: "Eelco Dolstra" <edolstra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] types.path.check: Avoid derivation instantiation
Date: Fri, 10 Jul 2026 15:22:55 +0000
Message-ID: <540399.patch.669192fcab2d@nixpkgs.nixlore.dev>
In-Reply-To: <540399@nixpkgs.nixlore.dev>
References: <540399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540399/commits/669192fcab2d83639a8bb6dcfa31be62610e4562
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the argument is a derivation, applying toString forces it to be
instantiated to the Nix store, which is expensive when doing an
operation that shouldn't instantiate (e.g. `nix flake show` or tab
completion on attribute names).

We can avoid that by checking that the argument is a derivation, since
then it always represents an absolute path when coerced to a string.
---
 lib/types.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/types.nix b/lib/types.nix
index 8ed7bec21713..19d74642089c 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -691,7 +691,7 @@ rec {
               else
                 /. + builtins.unsafeDiscardStringContext x
             );
-            isAbsolute = substring 0 1 (toString x) == "/";
+            isAbsolute = x.type or null == "derivation" || substring 0 1 (toString x) == "/";
             isExpectedType = (
               if inStore == null || inStore then isStringLike x else isString x # Do not allow a true path, which could be copied to the store later on.
             );
