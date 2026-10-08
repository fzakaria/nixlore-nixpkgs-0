From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 066/100] python3Packages.tomlkit.tests: fix the eval
Date: Thu, 08 Oct 2026 18:10:23 +0000
Message-ID: <571813.patch.8af9aaff1202@nixpkgs.nixlore.dev>
In-Reply-To: <571813@nixpkgs.nixlore.dev>
References: <571813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571813/commits/8af9aaff1202fbd6d1a7a593cdce8a12a1af6ba7
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the eval fails on `staging-next` as:

```
$ nix build --no-link -f. python3Packages.tomlkit.tests
error:
       … while evaluating the attribute 'pytest'
         at pkgs/development/python-modules/tomlkit/default.nix:42:5:
           41|     inherit remarshal;
           42|     pytest = tomlkit.override { doCheck = true; };
             |     ^
           43|   };

       … while calling a functor (an attribute set with a '__functor' attribute)
         at pkgs/development/python-modules/tomlkit/default.nix:42:14:
           41|     inherit remarshal;
           42|     pytest = tomlkit.override { doCheck = true; };
             |              ^
           43|   };

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: function 'anonymous lambda' called with unexpected argument 'doCheck'
       at pkgs/development/python-modules/tomlkit/default.nix:1:1:
            1| {
             | ^
            2|   lib,
```
---
 pkgs/development/python-modules/tomlkit/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/tomlkit/default.nix b/pkgs/development/python-modules/tomlkit/default.nix
index 55d5671be99c..c2df343ec360 100644
--- a/pkgs/development/python-modules/tomlkit/default.nix
+++ b/pkgs/development/python-modules/tomlkit/default.nix
@@ -39,7 +39,7 @@ buildPythonPackage (finalAttrs: {
 
   passthru.tests = {
     inherit remarshal;
-    pytest = tomlkit.override { doCheck = true; };
+    pytest = tomlkit.overrideAttrs { doCheck = true; };
   };
 
   meta = {
