From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/18] lib.modules: check `res` first when merging
Date: Fri, 08 May 2026 01:08:28 +0000
Message-ID: <517881.patch.b8930be77cc6@nixpkgs.nixlore.dev>
In-Reply-To: <517881@nixpkgs.nixlore.dev>
References: <517881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517881/commits/b8930be77cc6654d85909d144aa8f8c68b1183d9
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index e19d92124a95..aade6cd7b454 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -1057,7 +1057,7 @@ let
         res: opt:
         let
           typeSet =
-            if opt.options ? type && res ? type then
+            if res ? type && opt.options ? type then
               let
                 mergedType = res.type.typeMerge opt.options.type.functor;
               in
@@ -1072,7 +1072,7 @@ let
             else
               { };
 
-          bothHave = k: opt.options ? ${k} && res ? ${k};
+          bothHave = k: res ? ${k} && opt.options ? ${k};
         in
         if bothHave "default" || bothHave "example" || bothHave "description" || bothHave "apply" then
           # Keep in sync with the same error above!
