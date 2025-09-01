From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.attrsets.unionOfDisjoint: simplify explanation
Date: Mon, 01 Sep 2025 14:53:31 +0000
Message-ID: <439225.patch.bf4b47abc7de@nixpkgs.nixlore.dev>
In-Reply-To: <439225@nixpkgs.nixlore.dev>
References: <439225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439225/commits/bf4b47abc7deb373b5b09a7ae1d8968a0421483f
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The whole business of `// z` is a confusing implementation detail for
the reader.
---
 lib/attrsets.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index fe51c8149a61..d47e72bb2910 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -2085,10 +2085,8 @@ rec {
   dontRecurseIntoAttrs = attrs: attrs // { recurseForDerivations = false; };
 
   /**
-    `unionOfDisjoint x y` is equal to `x // y // z` where the
-    attrnames in `z` are the intersection of the attrnames in `x` and
-    `y`, and all values `assert` with an error message.  This
-     operator is commutative, unlike (//).
+    `unionOfDisjoint x y` is equal to `x // y`, but accessing attributes present
+    in both `x` and `y` will throw an error.  This operator is commutative, unlike `//`.
 
     # Inputs
 
