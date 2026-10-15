From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] lib/customisation/makeOverridable: reuse the function implicitly
Date: Thu, 15 Oct 2026 04:38:15 +0000
Message-ID: <574245.patch.ba55a8d8a234@nixpkgs.nixlore.dev>
In-Reply-To: <574245@nixpkgs.nixlore.dev>
References: <574245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574245/commits/ba55a8d8a234ffce1c80555793985af8f8a4cfa7
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/customisation.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index 6667b36f4c51..a7ec126bfe35 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -172,7 +172,7 @@ rec {
 
               This function was provided by `lib.makeOverridable`.
             */
-            newArgs: makeOverridable f (origArgs // (if isFunction newArgs then newArgs origArgs else newArgs))
+            newArgs: f' (origArgs // (if isFunction newArgs then newArgs origArgs else newArgs))
           );
         in
         if isAttrs result then
