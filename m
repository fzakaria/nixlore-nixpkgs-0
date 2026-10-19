From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/19] nginx.allDynamicModules: init infrastructure for building modules outside of nginx
Date: Mon, 19 Oct 2026 16:44:43 +0000
Message-ID: <576042.patch.6f6eaa394aea@nixpkgs.nixlore.dev>
In-Reply-To: <576042@nixpkgs.nixlore.dev>
References: <576042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576042/commits/6f6eaa394aeabc9abb258476b332b7975d630727
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/web-servers/nginx/default.nix    | 28 +++++++++++++++++++
 pkgs/servers/http/nginx/generic.nix           | 19 +++++++++++++
 pkgs/top-level/all-packages.nix               |  3 ++
 3 files changed, 50 insertions(+)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index e834899ed5b0..6a8d13a0f95b 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -37,6 +37,21 @@ let
   ) cfg.virtualHosts;
   inherit (config.networking) enableIPv6;
 
+  dynamicModules = cfg.dynamicModules cfg.package.allDynamicModules;
+
+  dynamicModulesImport = pkgs.runCommand "nginx-modules.conf" { } ''
+    shopt -s nullglob
+    ${lib.concatMapStrings (module: ''
+      sofiles=("${module}"/modules/*.so)
+      if (( ''${#sofiles[@]} == 0 )); then
+        echo "nginx: dynamic modules were requested but no .so was produced in ${module}/modules" >&2
+        exit 1
+      fi
+    '') dynamicModules}
+    mkdir -p "$out/etc/nginx"
+    printf 'load_module %s;\n' "''${sofiles[@]}" > "$out/etc/nginx/dynamic-modules.conf"
+  '';
+
   # Mime.types values are taken from brotli sample configuration - https://github.com/google/ngx_brotli
   # and Nginx Server Configs - https://github.com/h5bp/server-configs-nginx
   # "text/html" is implicitly included in {brotli,gzip,zstd}_types
@@ -202,6 +217,10 @@ let
           (cfg.package.dynamicModules or [ ]) != [ ]
         ) "include ${cfg.package}/etc/nginx/dynamic-modules.conf;"}
 
+        ${optionalString (
+          dynamicModules != [ ]
+        ) "include ${dynamicModulesImport}/etc/nginx/dynamic-modules.conf;"}
+
         ${optionalString cfg.enableQuicBPF ''
           quic_bpf on;
         ''}
@@ -849,6 +868,15 @@ in
         '';
       };
 
+      dynamicModules = mkOption {
+        default = [ ];
+        type = types.functionTo (types.listOf types.package);
+        example = literalExpression "ms: [ ms.otel ]";
+        description = ''
+          Function that evaluates to a list of dynamically built modules to add.
+        '';
+      };
+
       lua = {
         enable = mkEnableOption ''
           Lua scripting in nginx via OpenResty's lua-nginx-module,
diff --git a/pkgs/servers/http/nginx/generic.nix b/pkgs/servers/http/nginx/generic.nix
index 20c4f4ddb176..6311417e68fa 100644
--- a/pkgs/servers/http/nginx/generic.nix
+++ b/pkgs/servers/http/nginx/generic.nix
@@ -9,6 +9,8 @@ outer@{
   libxml2,
   libxslt,
   nginx-doc,
+  makeScopeWithSplicing',
+  generateSplicesForMkScope,
 
   nixosTests,
   installShellFiles,
@@ -33,6 +35,7 @@ outer@{
   version,
   nginxVersion ? version,
   flavor ? "stable",
+  attrName ? "nginx${lib.toSentenceCase flavor}",
   src ? null, # defaults to upstream nginx ${version}
   hash ? null, # when not specifying src
   configureFlags ? [ ],
@@ -325,6 +328,22 @@ mkDerivation (finalAttrs: {
     '';
 
   passthru = {
+    allDynamicModules = makeScopeWithSplicing' {
+      otherSplices = generateSplicesForMkScope "${attrName}DynamicModules";
+      f =
+        self:
+        let
+          packages = lib.packagesFromDirectoryRecursive {
+            inherit (self) callPackage;
+            directory = ./dynamic-modules;
+          };
+        in
+        packages
+        // {
+          nginx = finalAttrs.finalPackage;
+        };
+    };
+
     inherit modules dynamicModules flavor;
     tests =
       passthru.tests or {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 20cb59028e30..9f2f3092a147 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7280,6 +7280,9 @@ with pkgs;
     ];
   };
 
+  nginxMainlineDynamicModules = nginxMainline.allDynamicModules;
+  nginxStableDynamicModules = nginxStable.allDynamicModules;
+
   mkNginxPlugin = callPackage ../servers/http/nginx/modules/builder.nix { };
   nginxModules = recurseIntoAttrs (
     lib.makeExtensible (
