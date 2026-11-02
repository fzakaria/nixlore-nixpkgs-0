From: "Tom Bereknyei" <tomberek@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib/modules: avoid per-step closure and redundant selects in mergeOptionDecls
Date: Mon, 02 Nov 2026 20:02:00 +0000
Message-ID: <582387.patch.8463ce558fbd@nixpkgs.nixlore.dev>
In-Reply-To: <582387@nixpkgs.nixlore.dev>
References: <582387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582387/commits/8463ce558fbdb43602a109695c6b83c7374e8904
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inline the bothHave closure into 4 direct checks, and bind opt.options
once instead of reselecting it 8 times per fold step.

Measured on a real NixOS+Plasma eval, output byte-identical:
nrFunctionCalls -2.35%, Envs -1.98% (-1.58% bytes), cpuTime -3.53%,
GC totalBytes -0.27%.

Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>
Assisted-by: Claude Sonnet 5 <noreply@anthropic.com>
---
 lib/modules.nix | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 64a86c55407f..3c4cbf750b86 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -1056,10 +1056,11 @@ let
       (
         res: opt:
         let
+          optOptions = opt.options;
           typeSet =
-            if res ? type && opt.options ? type then
+            if res ? type && optOptions ? type then
               let
-                mergedType = res.type.typeMerge opt.options.type.functor;
+                mergedType = res.type.typeMerge optOptions.type.functor;
               in
               if mergedType != null then
                 {
@@ -1072,22 +1073,26 @@ let
             else
               { };
 
-          bothHave = k: res ? ${k} && opt.options ? ${k};
         in
-        if bothHave "default" || bothHave "example" || bothHave "description" || bothHave "apply" then
+        if
+          (res ? default && optOptions ? default)
+          || (res ? example && optOptions ? example)
+          || (res ? description && optOptions ? description)
+          || (res ? apply && optOptions ? apply)
+        then
           # Keep in sync with the same error above!
           throw
             "The option `${showOption loc}' in `${opt._file}' is already declared in ${showFiles res.declarations}."
         else
           let
-            getSubModules = opt.options.type.getSubModules or null;
+            getSubModules = optOptions.type.getSubModules or null;
             submodules =
               if getSubModules != null then
                 map (setDefaultModuleLocation opt._file) getSubModules ++ res.options
               else
                 res.options;
           in
-          opt.options
+          optOptions
           // res
           // {
             declarations = res.declarations ++ [ opt._file ];
