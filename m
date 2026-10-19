From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/19] nginxModules: move to nginx*DynamicModules
Date: Mon, 19 Oct 2026 16:44:45 +0000
Message-ID: <576042.patch.6fc8fe19bb71@nixpkgs.nixlore.dev>
In-Reply-To: <576042@nixpkgs.nixlore.dev>
References: <576042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576042/commits/6fc8fe19bb71c8aa03492724f775fb00ee2d91d0
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/web-servers/nginx/default.nix    |  5 +-
 .../brotli-compression/package.nix            | 77 +++++++++++++++++++
 pkgs/servers/http/nginx/module-aliases.nix    |  1 +
 .../http/nginx/modules/brotli/package.nix     | 36 ---------
 4 files changed, 80 insertions(+), 39 deletions(-)
 create mode 100644 pkgs/servers/http/nginx/dynamic-modules/brotli-compression/package.nix
 delete mode 100644 pkgs/servers/http/nginx/modules/brotli/package.nix

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index 6a8d13a0f95b..1e259b664b19 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -1564,9 +1564,8 @@ in
         }
       ) vhostCertNames;
 
-    services.nginx.additionalModules =
-      optional cfg.recommendedBrotliSettings pkgs.nginxModules.brotli
-      ++ lib.optional cfg.experimentalZstdSettings pkgs.nginxModules.zstd;
+    services.nginx.additionalModules = lib.optional cfg.experimentalZstdSettings pkgs.nginxModules.zstd;
+    services.nginx.dynamicModules = lib.mkIf cfg.recommendedBrotliSettings (ms: [ms.brotli-compression]);
 
     services.nginx.virtualHosts.localhost = mkIf cfg.statusPage {
       serverAliases = [ "127.0.0.1" ] ++ lib.optional config.networking.enableIPv6 "[::1]";
diff --git a/pkgs/servers/http/nginx/dynamic-modules/brotli-compression/package.nix b/pkgs/servers/http/nginx/dynamic-modules/brotli-compression/package.nix
new file mode 100644
index 000000000000..e6e10bffe24b
--- /dev/null
+++ b/pkgs/servers/http/nginx/dynamic-modules/brotli-compression/package.nix
@@ -0,0 +1,77 @@
+{
+  brotli,
+  fetchFromGitHub,
+  lib,
+  stdenv,
+  nginx,
+  pkg-config,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "brotli";
+  version = "1.0.0rc-unstable-2023-10-09";
+
+  src = fetchFromGitHub {
+    owner = "google";
+    repo = "ngx_brotli";
+    rev = "a71f9312c2deb28875acc7bacfdd5695a111aa53";
+    hash = "sha256-5XSEqXyaIKoUzs1OC6WGPwqpx8JWaE0aMlfjvOoYs3U=";
+  };
+
+  buildInputs = [ brotli nginx ] ++ nginx.buildInputs;
+  nativeBuildInputs = [ pkg-config ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    mkdir -p $out/modules
+
+    cat >static/modules.c <<EOF
+    #include <ngx_config.h>
+    #include <ngx_core.h>
+
+    extern ngx_module_t ngx_http_brotli_static_module;
+
+    ngx_module_t* ngx_modules[] = {
+        &ngx_http_brotli_static_module,
+        NULL
+    };
+
+    char* ngx_module_names[] = {
+        "ngx_http_brotli_static_module",
+        NULL
+    };
+    EOF
+
+    $CC static/*.c -shared -o $out/modules/ngx_http_brotli_static_module.so
+
+    cat >filter/modules.c <<EOF
+    #include <ngx_config.h>
+    #include <ngx_core.h>
+
+    extern ngx_module_t ngx_http_brotli_filter_module;
+
+    ngx_module_t* ngx_modules[] = {
+        &ngx_http_brotli_filter_module,
+        NULL
+    };
+
+    char* ngx_module_names[] = {
+        "ngx_http_brotli_filter_module",
+        NULL
+    };
+    EOF
+    $CC filter/*.c -lbrotlienc -lbrotlidec -shared -o $out/modules/ngx_http_brotli_filter_module.so
+
+    runHook postBuild
+  '';
+
+  dontInstall = true;
+
+  meta = {
+    description = "Brotli compression";
+    homepage = "https://github.com/google/ngx_brotli";
+    license = lib.licenses.bsd2;
+    maintainers = [ ];
+  };
+})
diff --git a/pkgs/servers/http/nginx/module-aliases.nix b/pkgs/servers/http/nginx/module-aliases.nix
index be977d0bfa93..461e14c10688 100644
--- a/pkgs/servers/http/nginx/module-aliases.nix
+++ b/pkgs/servers/http/nginx/module-aliases.nix
@@ -4,6 +4,7 @@ self: {
   # keep-sorted start case=no numeric=yes block=yes
 
   auth-a2aclr = throw "auth-a2aclr was removed because its upstream is unmaintained and its pinned arpa2common dependency no longer builds"; # Added 2026-09-02
+  brotli = throw "brotli was removed from nginxModules because it's a dynamic module now. Use services.nginx.dynamicModules to install it."; # Added 2026-10-19
   fastcgi-cache-purge = throw "fastcgi-cache-purge was renamed to cache-purge";
   fluentd = throw "fluentd was removed due to lack of maintenance"; # Added 2026-08-02
   http_proxy_connect_module_v24 = throw "http_proxy_connect_module_v24 was removed because it was not compatible with any supported nginx version"; # Added 2026-07-29
diff --git a/pkgs/servers/http/nginx/modules/brotli/package.nix b/pkgs/servers/http/nginx/modules/brotli/package.nix
deleted file mode 100644
index 822f5232cbd6..000000000000
--- a/pkgs/servers/http/nginx/modules/brotli/package.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  brotli,
-  fetchFromGitHub,
-  lib,
-  mkNginxPlugin,
-}:
-
-mkNginxPlugin (finalAttrs: {
-  pname = "brotli";
-  version = "1.0.0rc-unstable-2023-10-09";
-
-  src = fetchFromGitHub {
-    owner = "google";
-    repo = "ngx_brotli";
-    rev = "a71f9312c2deb28875acc7bacfdd5695a111aa53";
-    hash = "sha256-5XSEqXyaIKoUzs1OC6WGPwqpx8JWaE0aMlfjvOoYs3U=";
-  };
-
-  postPatch = ''
-    substituteInPlace filter/config \
-      --replace-fail '$ngx_addon_dir/deps/brotli/c' ${lib.getDev brotli}
-  '';
-
-  buildInputs = [ brotli ];
-
-  passthru = {
-    dynamic = true;
-  };
-
-  meta = {
-    description = "Brotli compression";
-    homepage = "https://github.com/google/ngx_brotli";
-    license = lib.licenses.bsd2;
-    maintainers = [ ];
-  };
-})
