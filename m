From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/15] lib.gvariant.mkArray: refactor
Date: Tue, 26 May 2026 17:51:18 +0000
Message-ID: <524523.patch.e1ae8a8194f6@nixpkgs.nixlore.dev>
In-Reply-To: <524523@nixpkgs.nixlore.dev>
References: <524523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524523/commits/e1ae8a8194f6aa153286aee24fb1d3ddd25662f5
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/gvariant.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/lib/gvariant.nix b/lib/gvariant.nix
index 810e0db799bd..d47d5120ef9a 100644
--- a/lib/gvariant.nix
+++ b/lib/gvariant.nix
@@ -194,11 +194,12 @@ rec {
       vs = map mkValue (
         if elems == [ ] then throw "Please create empty array with mkEmptyArray." else elems
       );
+      firstType = (head vs).type;
       elemType =
-        if lib.any (t: (head vs).type != t) (map (v: v.type) vs) then
+        if lib.any (v: v.type != firstType) vs then
           throw "Elements in a list should have same type."
         else
-          (head vs).type;
+          firstType;
     in
     mkPrimitive (type.arrayOf elemType) vs
     // {
