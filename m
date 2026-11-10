From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/20] lib/modules/unifyModuleSyntax: avoid let variable
Date: Tue, 10 Nov 2026 17:56:21 +0000
Message-ID: <586292.patch.80bd1493096f@nixpkgs.nixlore.dev>
In-Reply-To: <586292@nixpkgs.nixlore.dev>
References: <586292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586292/commits/80bd1493096f679e1b25a6f907aa960739625105
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only used to throw an error - better to recompute there.
---
 lib/modules.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 9f0d71d3c23e..eff2d2917d26 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -722,10 +722,10 @@ let
           config;
     in
     if m ? config || m ? options then
-      let
-        badAttrs = removeAttrs m attrsToRemove;
-      in
-      if badAttrs != { } then
+      if removeAttrs m attrsToRemove != { } then
+        let
+          badAttrs = removeAttrs m attrsToRemove; # Recompute for the error message
+        in
         throw "Module `${key}' has an unsupported attribute `${head (attrNames badAttrs)}'. This is caused by introducing a top-level `config' or `options' attribute. Add configuration attributes immediately on the top level instead, or move all of them (namely: ${toString (attrNames badAttrs)}) into the explicit `config' attribute."
       else
         {
