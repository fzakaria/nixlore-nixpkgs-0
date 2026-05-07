From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] lib.types: inline `tail` binding
Date: Thu, 07 May 2026 22:59:06 +0000
Message-ID: <517843.patch.9b693534b489@nixpkgs.nixlore.dev>
In-Reply-To: <517843@nixpkgs.nixlore.dev>
References: <517843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517843/commits/9b693534b489f629345c59effd8eb0ac19c35af8
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index 809b11c247c5..d40b044792ff 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -1585,9 +1585,8 @@ rec {
     let
       head' =
         if ts == [ ] then throw "types.oneOf needs to get at least one type in its argument" else head ts;
-      tail' = tail ts;
     in
-    foldl' either head' tail';
+    foldl' either head' (tail ts);
 
   # Either value of type `coercedType` or `finalType`, the former is
   # converted to `finalType` using `coerceFunc`.
