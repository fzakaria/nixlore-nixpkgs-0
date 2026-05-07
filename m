From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] lib.options: inline variable only used once
Date: Thu, 07 May 2026 20:25:28 +0000
Message-ID: <517802.patch.732db734cdaf@nixpkgs.nixlore.dev>
In-Reply-To: <517802@nixpkgs.nixlore.dev>
References: <517802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517802/commits/732db734cdafd0f28fee7225101d224a4af6fe8f
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/options.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/lib/options.nix b/lib/options.nix
index 99805cbafcfd..c92a31ad3d8d 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -324,17 +324,18 @@ rec {
       name' = if isList name then last name else name;
       default' = toList default;
       defaultText = showAttrPath default';
-      defaultValue = attrByPath default' (throw "${defaultText} cannot be found in ${pkgsText}") pkgs;
       defaults =
         if default != null then
           {
-            default = defaultValue;
+            default = attrByPath default' (throw "${defaultText} cannot be found in ${pkgsText}") pkgs;
             defaultText = literalExpression "${pkgsText}.${defaultText}";
           }
-        else
-          optionalAttrs nullable {
+        else if nullable then
+          {
             default = null;
-          };
+          }
+        else
+          { };
     in
     mkOption (
       defaults
