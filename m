From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/18] lib.modules: inline mergedType into a lower scope
Date: Fri, 08 May 2026 01:08:24 +0000
Message-ID: <517881.patch.47e958cd9a67@nixpkgs.nixlore.dev>
In-Reply-To: <517881@nixpkgs.nixlore.dev>
References: <517881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517881/commits/47e958cd9a67c7f46baacfae62df1a7ce4f5bde3
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will only be used if `res ? type` (which is barely ever true, since
there's typically only ever one decl). We can avoid the thunk in every
case.
---
 lib/modules.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index c53cd8185e91..474040c270df 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -1043,10 +1043,11 @@ let
       (
         res: opt:
         let
-          mergedType = res.type.typeMerge opt.options.type.functor;
-
           typeSet =
             if opt.options ? type && res ? type then
+              let
+                mergedType = res.type.typeMerge opt.options.type.functor;
+              in
               if mergedType != null then
                 {
                   type = mergedType;
