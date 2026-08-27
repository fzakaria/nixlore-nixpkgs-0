From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lib.extendMkDerivation: optimise for empty excludeDrvArgNames
Date: Thu, 27 Aug 2026 09:36:07 +0000
Message-ID: <556984.patch.082b9283cf78@nixpkgs.nixlore.dev>
In-Reply-To: <556984@nixpkgs.nixlore.dev>
References: <556984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556984/commits/082b9283cf78dc8074d7d5e36cc96ac0d3873b6b
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/customisation.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index 4844b82293fa..d88f28cd35af 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -905,7 +905,8 @@ rec {
             let
               previous = if isFunction fpargs then fpargs final else fpargs;
             in
-            removeAttrs previous excludeDrvArgNames // extendDrvArgs final previous
+            (if excludeDrvArgNames == [ ] then previous else removeAttrs previous excludeDrvArgNames)
+            // extendDrvArgs final previous
           )
         );
 
