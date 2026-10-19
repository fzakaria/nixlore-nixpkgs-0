From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/19] WIP drop old builder for dynamic modules
Date: Mon, 19 Oct 2026 16:44:46 +0000
Message-ID: <576042.patch.70a8054e115b@nixpkgs.nixlore.dev>
In-Reply-To: <576042@nixpkgs.nixlore.dev>
References: <576042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576042/commits/70a8054e115bad4b9bd96fd73e11bd69db80af33
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/web-servers/nginx/default.nix    |  4 ----
 pkgs/servers/http/nginx/generic.nix           | 19 ++-----------------
 2 files changed, 2 insertions(+), 21 deletions(-)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index 1e259b664b19..02fdf8bfdca1 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -213,10 +213,6 @@ let
         worker_processes ${cfg.workerProcesses};
 
         # load_module is a main-context directive that must precede events{}/http{}.
-        ${optionalString (
-          (cfg.package.dynamicModules or [ ]) != [ ]
-        ) "include ${cfg.package}/etc/nginx/dynamic-modules.conf;"}
-
         ${optionalString (
           dynamicModules != [ ]
         ) "include ${dynamicModulesImport}/etc/nginx/dynamic-modules.conf;"}
diff --git a/pkgs/servers/http/nginx/generic.nix b/pkgs/servers/http/nginx/generic.nix
index 6311417e68fa..c325b43eabbb 100644
--- a/pkgs/servers/http/nginx/generic.nix
+++ b/pkgs/servers/http/nginx/generic.nix
@@ -62,8 +62,6 @@ let
 
   moduleNames = map (mod: mod.pname) modules;
 
-  dynamicModules = lib.filter (mod: mod.dynamic or false) modules;
-
   mapModules =
     attrPath:
     lib.flip lib.concatMap modules (
@@ -188,7 +186,6 @@ mkDerivation (finalAttrs: {
   ++ lib.optional (
     stdenv.buildPlatform != stdenv.hostPlatform
   ) "--crossbuild=${stdenv.hostPlatform.uname.system}::${stdenv.hostPlatform.uname.processor}"
-  ++ lib.optional (dynamicModules != [ ]) "--modules-path=${placeholder "out"}/modules"
   ++ configureFlags;
 
   env = {
@@ -303,19 +300,7 @@ mkDerivation (finalAttrs: {
   inherit stripDebugList;
 
   postInstall =
-    let
-      dynamicPost = lib.optionalString (dynamicModules != [ ]) ''
-        shopt -s nullglob
-        sofiles=("$out"/modules/*.so)
-        if (( ''${#sofiles[@]} == 0 )); then
-          echo "nginx: dynamic modules were requested but no .so was produced in $out/modules" >&2
-          exit 1
-        fi
-        mkdir -p "$out/etc/nginx"
-        printf 'load_module %s;\n' "''${sofiles[@]}" > "$out/etc/nginx/dynamic-modules.conf"
-      '';
-    in
-    postInstall + dynamicPost + ''
+    postInstall + ''
       mkdir -p $dev/include/nginx $dev/nix-support/
       find src objs -name '*.h' -not -path 'src/os/win32/*' -print0 | xargs -0 -I {} cp -v {} $dev/include/nginx
 
@@ -344,7 +329,7 @@ mkDerivation (finalAttrs: {
         };
     };
 
-    inherit modules dynamicModules flavor;
+    inherit modules flavor;
     tests =
       passthru.tests or {
         inherit (nixosTests.nginx.${flavor})
