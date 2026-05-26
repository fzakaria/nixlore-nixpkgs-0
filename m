From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/15] lib.gvariant: remove throwIfNot usage
Date: Tue, 26 May 2026 17:51:17 +0000
Message-ID: <524523.patch.feb74fca3771@nixpkgs.nixlore.dev>
In-Reply-To: <524523@nixpkgs.nixlore.dev>
References: <524523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524523/commits/feb74fca3771f93fabdc86b6f682cbe276e487ad
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

throwIfNot sends our error message through a function call, even if the
error condition doesn't trigger. This requires a lot of thunk allocation
that can be easily avoided.
---
 lib/gvariant.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/lib/gvariant.nix b/lib/gvariant.nix
index 3749e4c82d3b..810e0db799bd 100644
--- a/lib/gvariant.nix
+++ b/lib/gvariant.nix
@@ -194,9 +194,11 @@ rec {
       vs = map mkValue (
         if elems == [ ] then throw "Please create empty array with mkEmptyArray." else elems
       );
-      elemType = lib.throwIfNot (lib.all (t: (head vs).type == t) (
-        map (v: v.type) vs
-      )) "Elements in a list should have same type." (head vs).type;
+      elemType =
+        if lib.any (t: (head vs).type != t) (map (v: v.type) vs) then
+          throw "Elements in a list should have same type."
+        else
+          (head vs).type;
     in
     mkPrimitive (type.arrayOf elemType) vs
     // {
