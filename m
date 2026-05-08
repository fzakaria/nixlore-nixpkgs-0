From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/18] lib.modules: inline several variables in definition merge
Date: Fri, 08 May 2026 01:08:21 +0000
Message-ID: <517881.patch.2abe9edb0b56@nixpkgs.nixlore.dev>
In-Reply-To: <517881@nixpkgs.nixlore.dev>
References: <517881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517881/commits/2abe9edb0b56e599e1039fed8890e747ce15e14e
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 2fcbb1102d3e..cf44e3c66854 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -1043,14 +1043,11 @@ let
       (
         res: opt:
         let
-          t = res.type;
-          t' = opt.options.type;
-          mergedType = t.typeMerge t'.functor;
-          typesMergeable = mergedType != null;
+          mergedType = res.type.typeMerge opt.options.type.functor;
 
           typeSet =
             if opt.options ? type && res ? type then
-              if typesMergeable then
+              if mergedType != null then
                 {
                   type = mergedType;
                 }
