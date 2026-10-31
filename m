From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nginxModules.lua: fix `tests` eval
Date: Sat, 31 Oct 2026 20:37:11 +0000
Message-ID: <581527.patch.39b15c34524f@nixpkgs.nixlore.dev>
In-Reply-To: <581527@nixpkgs.nixlore.dev>
References: <581527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581527/commits/39b15c34524ffe951f116d8b9041a5b78f5a12d5
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the eval in `master` fails as:

```
$ nix build --no-link -f. nginxModules.lua.tests
error:
       … while evaluating a branch condition
         at lib/customisation.nix:326:5:
          325|     # if nonempty, check if the function has defaults for those other args
          326|     if unpassedArgs == { } || all (value: value) (attrValues unpassedArgs) then
             |     ^
          327|       makeOverridable f allArgs

       … in the left operand of the OR (||) operator
         at lib/customisation.nix:326:28:
          325|     # if nonempty, check if the function has defaults for those other args
          326|     if unpassedArgs == { } || all (value: value) (attrValues unpassedArgs) then
             |                            ^
          327|       makeOverridable f allArgs

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: syntax error, unexpected '.'
       at pkgs/servers/http/nginx/modules/lua/package.nix:30:31:
           29|   passthru.tests = {
           30|     inherit (nixosTests) nginx.mainline.lua;
             |                               ^
           31|   };
```
---
 pkgs/servers/http/nginx/modules/lua/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/http/nginx/modules/lua/package.nix b/pkgs/servers/http/nginx/modules/lua/package.nix
index b9923478be51..22b80387730e 100644
--- a/pkgs/servers/http/nginx/modules/lua/package.nix
+++ b/pkgs/servers/http/nginx/modules/lua/package.nix
@@ -27,7 +27,7 @@ mkNginxPlugin (finalAttrs: {
   '';
 
   passthru.tests = {
-    inherit (nixosTests) nginx-lua;
+    nginx-lua = nixosTests.nginx.mainline.lua;
   };
 
   meta = {
