From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] fetchurl: avoid rewriteURL logic if it's null
Date: Fri, 22 May 2026 04:39:22 +0000
Message-ID: <522909.patch.62972398d8f7@nixpkgs.nixlore.dev>
In-Reply-To: <522909@nixpkgs.nixlore.dev>
References: <522909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522909/commits/62972398d8f7885900bbcad269dacfcef4b60135
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchurl/boot.nix    | 24 +++++++++++++--------
 pkgs/build-support/fetchurl/default.nix | 28 +++++++++++++++----------
 pkgs/top-level/config.nix               |  4 ++--
 3 files changed, 34 insertions(+), 22 deletions(-)

diff --git a/pkgs/build-support/fetchurl/boot.nix b/pkgs/build-support/fetchurl/boot.nix
index a950b9983329..a3e487958421 100644
--- a/pkgs/build-support/fetchurl/boot.nix
+++ b/pkgs/build-support/fetchurl/boot.nix
@@ -6,7 +6,20 @@ in
   rewriteURL,
   system,
 }:
-
+let
+  handleUrl =
+    if rewriteURL == null then
+      url: url
+    else
+      url:
+      let
+        u = rewriteURL url;
+      in
+      if builtins.isString u then
+        u
+      else
+        throw "rewriteURL deleted the only URL passed to fetchurlBoot (was ${url})";
+in
 {
   url ? builtins.head urls,
   urls ? [ ],
@@ -31,14 +44,7 @@ import <nix/fetchurl.nix> {
     # Handle mirror:// URIs. Since <nix/fetchurl.nix> currently
     # supports only one URI, use the first listed mirror.
     let
-      url_ =
-        let
-          u = rewriteURL url;
-        in
-        if builtins.isString u then
-          u
-        else
-          throw "rewriteURL deleted the only URL passed to fetchurlBoot (was ${url})";
+      url_ = handleUrl url;
       m = builtins.match "mirror://([a-z]+)/(.*)" url_;
     in
     if m == null then url_ else builtins.head (mirrors.${builtins.elemAt m 0}) + (builtins.elemAt m 1);
diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
index a5feb5f03006..cb2c5c8cffc3 100644
--- a/pkgs/build-support/fetchurl/default.nix
+++ b/pkgs/build-support/fetchurl/default.nix
@@ -85,6 +85,22 @@ let
     else
       map (mirror: mirror + elemAt mirrorSplit 1) mirrorList;
 
+  rewriteAllUrls =
+    urls:
+    if rewriteURL == null then
+      urls
+    else
+      let
+        u = concatMap (
+          url:
+          let
+            rewritten = rewriteURL url;
+          in
+          if isString rewritten then [ rewritten ] else [ ]
+        ) urls;
+      in
+      if u == [ ] then throw "urls is empty after rewriteURL (was ${toString urls})" else u;
+
   impureEnvVars =
     lib.fetchers.proxyImpureEnvVars
     ++ [
@@ -210,17 +226,7 @@ lib.extendMkDerivation {
         else
           throw "fetchurl requires either `url` or `urls` to be set: ${lib.generators.toPretty { } args}";
 
-      urls_ =
-        let
-          u = concatMap (
-            url:
-            let
-              rewritten = rewriteURL url;
-            in
-            if isString rewritten then [ rewritten ] else [ ]
-          ) preRewriteUrls;
-        in
-        if u == [ ] then throw "urls is empty after rewriteURL (was ${toString preRewriteUrls})" else u;
+      urls_ = rewriteAllUrls preRewriteUrls;
 
       hash_ =
         if
diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
index 526dd4182702..701d44cd2605 100644
--- a/pkgs/top-level/config.nix
+++ b/pkgs/top-level/config.nix
@@ -422,7 +422,7 @@ let
     };
 
     rewriteURL = mkOption {
-      type = types.functionTo (types.nullOr types.str);
+      type = types.nullOr (types.functionTo (types.nullOr types.str));
       description = ''
         A hook to rewrite/filter URLs before they are fetched.
 
@@ -432,7 +432,7 @@ let
 
         The intended use is to allow URL rewriting to insert company-internal mirrors, or work around company firewalls and similar network restrictions.
       '';
-      default = lib.id;
+      default = null;
       defaultText = literalExpression "(url: url)";
       example = literalExpression ''
         {
