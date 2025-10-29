From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/mapAttrsRecursiveCond: preserve lazyness of value when cond is false already
Date: Wed, 29 Oct 2025 15:38:11 +0000
Message-ID: <456752.patch.329ef0f5d87e@nixpkgs.nixlore.dev>
In-Reply-To: <456752@nixpkgs.nixlore.dev>
References: <456752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456752/commits/329ef0f5d87e0aa7725afcab23bb15b3f9e9ba1b
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/attrsets.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 564625050b6a..2cd8868b61df 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -1186,7 +1186,7 @@ rec {
         path:
         mapAttrs (
           name: value:
-          if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
+          if cond value && isAttrs value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
         );
     in
     recurse [ ] set;
