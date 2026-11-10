From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/20] lib/modules/mergeDefinitions: avoid discharging in common case
Date: Tue, 10 Nov 2026 17:56:37 +0000
Message-ID: <586292.patch.bb0633d5061f@nixpkgs.nixlore.dev>
In-Reply-To: <586292@nixpkgs.nixlore.dev>
References: <586292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586292/commits/bb0633d5061f02aeecde4757ebd55f979606b0f3
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix | 27 +++++++++++++++++----------
 1 file changed, 17 insertions(+), 10 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index d6d03b2a53c9..49559731b8bf 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -1395,17 +1395,24 @@ let
         let
           # Process mkMerge and mkIf properties.
           defsNormalized = concatMap (
-            { file, value, ... }:
-            map (
-              v:
-              if v._type or null == "definition" then
-                v
+            { file, value, ... }@def:
+            addErrorContext "while evaluating definitions from `${file}':" (
+              if value ? _type then
+                map (
+                  v:
+                  if v._type or null == "definition" then
+                    v
+                  else
+                    {
+                      inherit file;
+                      value = v;
+                    }
+                ) (dischargeProperties value)
               else
-                {
-                  inherit file;
-                  value = v;
-                }
-            ) (addErrorContext "while evaluating definitions from `${file}':" (dischargeProperties value))
+                [
+                  def
+                ]
+            )
           ) defs;
 
           # Process mkOverride properties.
