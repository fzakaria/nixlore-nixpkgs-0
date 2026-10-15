From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] lib/customisation/makeOverridable: inline key mirrorArgs call
Date: Thu, 15 Oct 2026 04:38:16 +0000
Message-ID: <574245.patch.18c3fd151346@nixpkgs.nixlore.dev>
In-Reply-To: <574245@nixpkgs.nixlore.dev>
References: <574245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574245/commits/18c3fd151346760ef596d0506bc517af704993da
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prevents a merge.
---
 lib/customisation.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index a7ec126bfe35..b6c00d9ab8d1 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -211,12 +211,12 @@ rec {
     if isAttrs f then
       # Preserve additional attributes for f
       f
-      // (mirrorArgs f')
-      # Decorate f.override if presented
       // {
+        __functor = self: f';
+        __functionArgs = fArgs;
+        # Decorate f.override if presented
         ${if f ? override then "override" else null} = fdrv: makeOverridable (f.override fdrv);
       }
-
     else
       mirrorArgs f';
 
