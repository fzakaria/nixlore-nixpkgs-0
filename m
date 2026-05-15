From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] lib.extendDerivation: recompute outputs when calculating `all`
Date: Fri, 15 May 2026 23:22:54 +0000
Message-ID: <520652.patch.bf55e34718c0@nixpkgs.nixlore.dev>
In-Reply-To: <520652@nixpkgs.nixlore.dev>
References: <520652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520652/commits/bf55e34718c0fb03dfe423311773b0330c02df50
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/customisation.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index 700a2abe45bc..d60cf3402cda 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -423,13 +423,10 @@ rec {
         };
       commonAttrs =
         if !drv ? outputs || drv.outputs == defaultOutputs then
-          let
-            out = mkOutput "out";
-          in
           drv
           // {
-            inherit out;
-            all = [ out ];
+            out = mkOutput "out";
+            all = [ (mkOutput "out") ]; # all is almost never accessed, so we prefer to recompute
             drvPath =
               assert condition;
               drv.drvPath;
