From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib.extendDerivation: add exe attribute
Date: Thu, 16 Apr 2026 09:53:06 +0000
Message-ID: <510543.patch.ba01144b2e76@nixpkgs.nixlore.dev>
In-Reply-To: <510543@nixpkgs.nixlore.dev>
References: <510543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510543/commits/ba01144b2e76397b7d813ff8f34730b9553d4023
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Four benefits:
1. performance: the lookup and string ops are memoized, improving performance on reuse,
   and calls are avoided
2. ux: shorter syntax
3. ux: (even) more easily discoverable
4. flexibility: the exe attribute can be customized to an arbitrary location
---
 lib/customisation.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index ce00e364ba76..9c9b322428a2 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -411,8 +411,13 @@ rec {
     let
       outputs = drv.outputs or [ "out" ];
 
+      exeAttrs =
+        optionalAttrs (passthru ? meta.mainProgram && !(drv ? exe)) {
+          exe = "${lib.getBin commonAttrs}/bin/${passthru.meta.mainProgram}";
+        };
+
       commonAttrs =
-        drv // (listToAttrs outputsList) // { all = map (x: x.value) outputsList; } // passthru;
+        drv // (listToAttrs outputsList) // { all = map (x: x.value) outputsList; } // exeAttrs // passthru;
 
       outputToAttrListElement = outputName: {
         name = outputName;
