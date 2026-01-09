From: "Silvan Mosberger" <silvan.mosberger@moduscreate.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] meta-types.nix: Better error messages for attrsOf and listOf
Date: Fri, 09 Jan 2026 21:23:53 +0000
Message-ID: <478539.patch.60ef7769123d@nixpkgs.nixlore.dev>
In-Reply-To: <478539@nixpkgs.nixlore.dev>
References: <478539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478539/commits/60ef7769123d7f0d78cce3b80303c632147072ff
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/meta-types.nix | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/pkgs/stdenv/generic/meta-types.nix b/pkgs/stdenv/generic/meta-types.nix
index 1c53e6b7bf9d..c43770cc2629 100644
--- a/pkgs/stdenv/generic/meta-types.nix
+++ b/pkgs/stdenv/generic/meta-types.nix
@@ -93,6 +93,14 @@ lib.fix (self: {
       verify =
         # attrsOf<any> can be optimised to just isAttrs
         if t == self.any then isAttrs else attrs: isAttrs attrs && all verify (attrValues attrs);
+      errors =
+        ctx: attrs:
+        if !isAttrs attrs then
+          self.errors self.attrs ctx attrs
+        else
+          concatMap (
+            name: lib.optionals (!verify attrs.${name}) (self.errors t "${ctx}.${name}" attrs.${name})
+          ) (attrNames attrs);
     };
 
   listOf =
@@ -106,6 +114,19 @@ lib.fix (self: {
       verify =
         # listOf<any> can be optimised to just isList
         if t == self.any then isList else v: isList v && all verify v;
+      errors =
+        ctx: v:
+        if !isList v then
+          self.errors self.list ctx v
+        else
+          lib.concatMap ({ valid, errors }: errors) (
+            lib.filter ({ valid, errors }: !valid) (
+              lib.imap0 (i: el: {
+                valid = verify el;
+                errors = self.errors t "${ctx}.${toString i}" el;
+              }) v
+            )
+          );
     };
 
   union =
