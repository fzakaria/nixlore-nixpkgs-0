From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/15] lib.gvariant: remove throwIf usage
Date: Tue, 26 May 2026 17:51:14 +0000
Message-ID: <524523.patch.dd6f1736b78c@nixpkgs.nixlore.dev>
In-Reply-To: <524523@nixpkgs.nixlore.dev>
References: <524523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524523/commits/dd6f1736b78c83593544cf9959750973f2efc93a
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

throwIf sends our error message through a function call, even if the
error condition doesn't trigger. This requires a lot of thunk allocation
that can be easily avoided.
---
 lib/gvariant.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/lib/gvariant.nix b/lib/gvariant.nix
index f64808347ee8..3749e4c82d3b 100644
--- a/lib/gvariant.nix
+++ b/lib/gvariant.nix
@@ -191,7 +191,9 @@ rec {
   mkArray =
     elems:
     let
-      vs = map mkValue (lib.throwIf (elems == [ ]) "Please create empty array with mkEmptyArray." elems);
+      vs = map mkValue (
+        if elems == [ ] then throw "Please create empty array with mkEmptyArray." else elems
+      );
       elemType = lib.throwIfNot (lib.all (t: (head vs).type == t) (
         map (v: v.type) vs
       )) "Elements in a list should have same type." (head vs).type;
