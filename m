From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] lib.extendMkDerivation: optimise for empty excludeDrvArgNames
Date: Sun, 16 Aug 2026 08:06:47 +0000
Message-ID: <553251.patch.27744407e4ca@nixpkgs.nixlore.dev>
In-Reply-To: <553251@nixpkgs.nixlore.dev>
References: <553251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553251/commits/27744407e4ca421a5de03a96bed7ddff6cb0c522
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/customisation.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index 4844b82293fa..cbe4db24a514 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -904,8 +904,10 @@ rec {
             final:
             let
               previous = if isFunction fpargs then fpargs final else fpargs;
+              background =
+                if excludeDrvArgNames == [ ] then previous else removeAttrs previous excludeDrvArgNames;
             in
-            removeAttrs previous excludeDrvArgNames // extendDrvArgs final previous
+            background // extendDrvArgs final previous
           )
         );
 
