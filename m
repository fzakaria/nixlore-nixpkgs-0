From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/19] lib/modules: destructure modules when collecting declarations
Date: Thu, 05 Nov 2026 00:39:17 +0000
Message-ID: <583396.patch.a82b702ec698@nixpkgs.nixlore.dev>
In-Reply-To: <583396@nixpkgs.nixlore.dev>
References: <583396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583396/commits/a82b702ec6986d9d06730bf5f8cbabc9564c1f1a
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Every declaration copied `module._file` with a select, which costs a
thunk per declared option. If instead we destructure the module,
we bind `_file` and `options` once, and the declarations can refer
to them directly.

Wins vs. parent:

- 35k fewer envs
- 91k fewer thunks
- 35k fewer lookups
---
 lib/modules.nix | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index a801d4c6cf68..081f325d4c29 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -826,22 +826,19 @@ let
       # an attrset 'name' => list of submodules that declare ‘name’.
       declsByName = zipAttrs (
         map (
-          module:
-          let
-            subtree = module.options;
-          in
-          if !(isAttrs subtree) then
+          { _file, options, ... }:
+          if !(isAttrs options) then
             throw ''
               An option declaration for `${concatStringsSep "." prefix}' has type
-              `${typeOf subtree}' rather than an attribute set.
+              `${typeOf options}' rather than an attribute set.
               Did you mean to define this outside of `options'?
             ''
           else
             mapAttrs (n: option: {
-              _file = module._file;
-              pos = unsafeGetAttrPos n subtree;
+              inherit _file;
+              pos = unsafeGetAttrPos n options;
               options = option;
-            }) subtree
+            }) options
         ) modules
       );
 
