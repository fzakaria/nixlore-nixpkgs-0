From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] lib.types: use `head foo` instead of `elemAt foo 0`
Date: Thu, 07 May 2026 22:59:05 +0000
Message-ID: <517843.patch.51a39dc7688c@nixpkgs.nixlore.dev>
In-Reply-To: <517843@nixpkgs.nixlore.dev>
References: <517843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517843/commits/51a39dc7688cef25c7e4bd4ac09ecad56fd25e2f
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/types.nix b/lib/types.nix
index 51e8150ba176..809b11c247c5 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -1565,7 +1565,7 @@ rec {
       typeMerge =
         f':
         let
-          mt1 = t1.typeMerge (elemAt f'.payload.elemType 0).functor;
+          mt1 = t1.typeMerge (head f'.payload.elemType).functor;
           mt2 = t2.typeMerge (elemAt f'.payload.elemType 1).functor;
         in
         if (name == f'.name) && (mt1 != null) && (mt2 != null) then functor.type mt1 mt2 else null;
