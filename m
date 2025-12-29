From: "Justin !" <just1602@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: fix broken-string-escape
Date: Mon, 29 Dec 2025 15:52:47 +0000
Message-ID: <475080.patch.91c7e9dcd70d@nixpkgs.nixlore.dev>
In-Reply-To: <475080@nixpkgs.nixlore.dev>
References: <475080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475080/commits/91c7e9dcd70d8be15f5f7287da65809414138fe4
X-GitHub-Login: just1602
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lix is going to warn, and in the future, error on broken string escape.
After a flaker run, the following escape were flagged as broken, so this
commit fix them to make sure Lix is still able to build nixpkgs once the
patch deprecating the broken escapes land.

(cherry picked from commit 127761a0326594596bb351fce92741b66b8ab85b)
---
 nixos/modules/services/networking/llama-swap.nix     |  2 +-
 nixos/modules/services/web-apps/baikal.nix           |  4 ++--
 nixos/modules/services/web-apps/drupal.nix           | 12 ++++++------
 nixos/modules/services/web-apps/limesurvey.nix       |  2 +-
 nixos/modules/services/web-apps/part-db.nix          |  2 +-
 nixos/modules/services/web-apps/tuliprox.nix         |  2 +-
 nixos/tests/web-apps/netbox/default.nix              |  2 +-
 .../rescript-editor-analysis.nix                     |  2 +-
 pkgs/by-name/be/beedii/package.nix                   |  2 +-
 pkgs/by-name/bl/bloaty/package.nix                   |  2 +-
 pkgs/by-name/bl/blst/package.nix                     | 10 +++++-----
 pkgs/by-name/dp/dput-ng/package.nix                  |  2 +-
 pkgs/by-name/ed/edgetx/package.nix                   |  2 +-
 pkgs/by-name/fi/filebeat8/package.nix                |  2 +-
 pkgs/by-name/fs/fstar/package.nix                    |  2 +-
 pkgs/by-name/lm/lmath/package.nix                    |  2 +-
 pkgs/by-name/re/rescript-language-server/package.nix |  2 +-
 pkgs/by-name/ze/zed-editor/package.nix               |  2 +-
 pkgs/by-name/zi/zizmor/package.nix                   |  2 +-
 pkgs/games/quake2/yquake2/default.nix                |  2 +-
 20 files changed, 30 insertions(+), 30 deletions(-)

diff --git a/nixos/modules/services/networking/llama-swap.nix b/nixos/modules/services/networking/llama-swap.nix
index c23107a89d58..34303868bbd2 100644
--- a/nixos/modules/services/networking/llama-swap.nix
+++ b/nixos/modules/services/networking/llama-swap.nix
@@ -48,7 +48,7 @@ in
           healthCheckTimeout = 60;
           models = {
             "some-model" = {
-              cmd = "$\{llama-server\} --port ''\${PORT} -m /var/lib/llama-cpp/models/some-model.gguf -ngl 0 --no-webui";
+              cmd = "''\${llama-server} --port ''\${PORT} -m /var/lib/llama-cpp/models/some-model.gguf -ngl 0 --no-webui";
               aliases = [
                 "the-best"
               ];
diff --git a/nixos/modules/services/web-apps/baikal.nix b/nixos/modules/services/web-apps/baikal.nix
index d1be94aa6204..1c3f89c510d2 100644
--- a/nixos/modules/services/web-apps/baikal.nix
+++ b/nixos/modules/services/web-apps/baikal.nix
@@ -83,11 +83,11 @@ in
             rewrite ^/.well-known/caldav  /dav.php redirect;
             rewrite ^/.well-known/carddav /dav.php redirect;
           '';
-          "~ /(\.ht|Core|Specific|config)".extraConfig = ''
+          "~ /(\\.ht|Core|Specific|config)".extraConfig = ''
             deny all;
             return 404;
           '';
-          "~ ^(.+\.php)(.*)$".extraConfig = ''
+          "~ ^(.+\\.php)(.*)$".extraConfig = ''
             try_files $fastcgi_script_name =404;
             include                   ${config.services.nginx.package}/conf/fastcgi.conf;
             fastcgi_split_path_info   ^(.+\.php)(.*)$;
diff --git a/nixos/modules/services/web-apps/drupal.nix b/nixos/modules/services/web-apps/drupal.nix
index f214d2c1789b..15bc426037ef 100644
--- a/nixos/modules/services/web-apps/drupal.nix
+++ b/nixos/modules/services/web-apps/drupal.nix
@@ -439,7 +439,7 @@ in
             index index.php;
           '';
           locations = {
-            "~ '\.php$|^/update.php'" = {
+            "~ '\\.php$|^/update\\.php'" = {
               extraConfig = ''
                 fastcgi_split_path_info ^(.+\.php)(/.+)$;
                 fastcgi_pass unix:${config.services.phpfpm.pools."drupal-${hostName}".socket};
@@ -470,7 +470,7 @@ in
                 access_log off;
               '';
             };
-            "~ \..*/.*\.php$" = {
+            "~ \\..*/.*\\.php$" = {
               extraConfig = ''
                 return 403;
               '';
@@ -480,7 +480,7 @@ in
                 return 403;
               '';
             };
-            "~ ^/sites/[^/]+/files/.*\.php$" = {
+            "~ ^/sites/[^/]+/files/.*\\.php$" = {
               extraConfig = ''
                 deny all;
               '';
@@ -500,13 +500,13 @@ in
                 rewrite ^ /index.php;
               '';
             };
-            "~ /vendor/.*\.php$" = {
+            "~ /vendor/.*\\.php$" = {
               extraConfig = ''
                 deny all;
                 return 404;
               '';
             };
-            "~* \.(js|css|png|jpg|jpeg|gif|ico|svg)$" = {
+            "~* \\.(js|css|png|jpg|jpeg|gif|ico|svg)$" = {
               extraConfig = ''
                 try_files $uri @rewrite;
                 expires max;
@@ -518,7 +518,7 @@ in
                 try_files $uri @rewrite;
               '';
             };
-            "~ ^(/[a-z\-]+)?/system/files/" = {
+            "~ ^(/[a-z\\-]+)?/system/files/" = {
               extraConfig = ''
                 try_files $uri /index.php?$query_string;
               '';
diff --git a/nixos/modules/services/web-apps/limesurvey.nix b/nixos/modules/services/web-apps/limesurvey.nix
index 8065efb7fcf8..926c44894b17 100644
--- a/nixos/modules/services/web-apps/limesurvey.nix
+++ b/nixos/modules/services/web-apps/limesurvey.nix
@@ -511,7 +511,7 @@ in
                 tryFiles = "$uri /index.php?$args";
               };
 
-              "~ \.php$".extraConfig = ''
+              "~ \\.php$".extraConfig = ''
                 fastcgi_pass unix:${config.services.phpfpm.pools."limesurvey".socket};
               '';
               "/tmp".root = "/var/lib/limesurvey";
diff --git a/nixos/modules/services/web-apps/part-db.nix b/nixos/modules/services/web-apps/part-db.nix
index 086cf8b31213..6f713d905141 100644
--- a/nixos/modules/services/web-apps/part-db.nix
+++ b/nixos/modules/services/web-apps/part-db.nix
@@ -179,7 +179,7 @@ in
                 sendfile off;
               '';
             };
-            "~ \.php$" = {
+            "~ \\.php$" = {
               extraConfig = ''
                 include ${config.services.nginx.package}/conf/fastcgi_params ;
                 fastcgi_param SCRIPT_FILENAME $request_filename;
diff --git a/nixos/modules/services/web-apps/tuliprox.nix b/nixos/modules/services/web-apps/tuliprox.nix
index f7b82ca9b3f6..20709dd43011 100644
--- a/nixos/modules/services/web-apps/tuliprox.nix
+++ b/nixos/modules/services/web-apps/tuliprox.nix
@@ -60,7 +60,7 @@ in
           }
           {
             name = "not_low_resolution";
-            value = "NOT (Title ~ \"(?i).*\(360p|240p\).*\")";
+            value = "NOT (Title ~ \"(?i).*(360p|240p).*\")";
           }
           {
             name = "all_channels";
diff --git a/nixos/tests/web-apps/netbox/default.nix b/nixos/tests/web-apps/netbox/default.nix
index e9636b3c6eea..b614b965ae6d 100644
--- a/nixos/tests/web-apps/netbox/default.nix
+++ b/nixos/tests/web-apps/netbox/default.nix
@@ -157,7 +157,7 @@ import ../../make-test-python.nix (
         '';
       in
       builtins.replaceStrings
-        [ "$\{changePassword}" "$\{testUser}" "$\{testPassword}" "$\{testGroup}" ]
+        [ "\${changePassword}" "\${testUser}" "\${testPassword}" "\${testGroup}" ]
         [ "${changePassword}" "${testUser}" "${testPassword}" "${testGroup}" ]
         (lib.readFile "${./testScript.py}");
   }
diff --git a/pkgs/applications/editors/vscode/extensions/chenglou92.rescript-vscode/rescript-editor-analysis.nix b/pkgs/applications/editors/vscode/extensions/chenglou92.rescript-vscode/rescript-editor-analysis.nix
index 7232795a8148..e0d0c19ec2bd 100644
--- a/pkgs/applications/editors/vscode/extensions/chenglou92.rescript-vscode/rescript-editor-analysis.nix
+++ b/pkgs/applications/editors/vscode/extensions/chenglou92.rescript-vscode/rescript-editor-analysis.nix
@@ -26,7 +26,7 @@ ocamlPackages.buildDunePackage rec {
   passthru.updateScript = nix-update-script {
     extraArgs = [
       "--version-regex"
-      "([0-9]+\.[0-9]+\.[0-9]+)"
+      "([0-9]+\\.[0-9]+\\.[0-9]+)"
     ];
   };
 
diff --git a/pkgs/by-name/be/beedii/package.nix b/pkgs/by-name/be/beedii/package.nix
index 621f7f206c7d..644e1981c54a 100644
--- a/pkgs/by-name/be/beedii/package.nix
+++ b/pkgs/by-name/be/beedii/package.nix
@@ -29,7 +29,7 @@ stdenvNoCC.mkDerivation rec {
 
     # This version does not include font files in the released assets.
     # https://github.com/webkul/beedii/issues/1
-    ignoredVersions = "^1\.2\.0$";
+    ignoredVersions = "^1\\.2\\.0$";
   };
 
   meta = {
diff --git a/pkgs/by-name/bl/bloaty/package.nix b/pkgs/by-name/bl/bloaty/package.nix
index a4e1e7f81294..08cb16425ec1 100644
--- a/pkgs/by-name/bl/bloaty/package.nix
+++ b/pkgs/by-name/bl/bloaty/package.nix
@@ -48,7 +48,7 @@ stdenv.mkDerivation {
     substituteInPlace CMakeLists.txt \
       --replace "find_package(Python COMPONENTS Interpreter)" "" \
       --replace "if(Python_FOUND AND LIT_EXECUTABLE" "if(LIT_EXECUTABLE" \
-      --replace "COMMAND \''\${Python_EXECUTABLE} \''\${LIT_EXECUTABLE}" "COMMAND \''\${LIT_EXECUTABLE}"
+      --replace "COMMAND \''${Python_EXECUTABLE} \''${LIT_EXECUTABLE}" "COMMAND \''${LIT_EXECUTABLE}"
     # wasm test fail. Possibly due to LLVM version < 17. See https://github.com/google/bloaty/pull/354
     rm -rf tests/wasm
   '';
diff --git a/pkgs/by-name/bl/blst/package.nix b/pkgs/by-name/bl/blst/package.nix
index 82d6e19a6bab..95b505c47143 100644
--- a/pkgs/by-name/bl/blst/package.nix
+++ b/pkgs/by-name/bl/blst/package.nix
@@ -44,17 +44,17 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir -p $out/lib/pkgconfig
     cat <<EOF > $out/lib/pkgconfig/libblst.pc
     prefix=$out
-    exec_prefix=''\\''${prefix}
-    libdir=''\\''${exec_prefix}/lib
-    includedir=''\\''${prefix}/include
+    exec_prefix=\''${prefix}
+    libdir=\''${exec_prefix}/lib
+    includedir=\''${prefix}/include
 
     Name: libblst
     Description: ${finalAttrs.meta.description}
     URL: ${finalAttrs.meta.homepage}
     Version: ${finalAttrs.version}
 
-    Cflags: -I''\\''${includedir}
-    Libs: -L''\\''${libdir} -lblst
+    Cflags: -I \''${includedir}
+    Libs: -L \''${libdir} -lblst
     Libs.private:
     EOF
 
diff --git a/pkgs/by-name/dp/dput-ng/package.nix b/pkgs/by-name/dp/dput-ng/package.nix
index 60ea99b969a3..d6f42da04d48 100644
--- a/pkgs/by-name/dp/dput-ng/package.nix
+++ b/pkgs/by-name/dp/dput-ng/package.nix
@@ -58,7 +58,7 @@ python3.pkgs.buildPythonApplication {
     # Essentially: all tags from 1.40 onwards start with `debian/`,
     # then the version, and then an optional suffix (usually reserved for backports).
     # We want to ignore the backport versions, and strip the `debian/` prefix.
-    extraArgs = [ "--version-regex=(?:debian\/)?(\d+(?:\.\d+)*)(?:[_\+].*)?" ];
+    extraArgs = [ "--version-regex=(?:debian/)?(\\d+(?:\\.\\d+)*)(?:[_+].*)?" ];
   };
 
   meta = {
diff --git a/pkgs/by-name/ed/edgetx/package.nix b/pkgs/by-name/ed/edgetx/package.nix
index ff523a052d32..02d6fd045f38 100644
--- a/pkgs/by-name/ed/edgetx/package.nix
+++ b/pkgs/by-name/ed/edgetx/package.nix
@@ -133,7 +133,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildPhase = ''
     runHook preBuild
 
-    cmakeCommonFlags="$''\{cmakeFlags[@]}"
+    cmakeCommonFlags="''${cmakeFlags[@]}"
     # This is the most sensible way to convert target name -> cmake options
     # aside from manually extracting bash variables from upstream's CI scripts
     # and converting that to nix expressions. Let's hope upstream doesn't break
diff --git a/pkgs/by-name/fi/filebeat8/package.nix b/pkgs/by-name/fi/filebeat8/package.nix
index 5691c0f4d2cf..8e7dfcf1e120 100644
--- a/pkgs/by-name/fi/filebeat8/package.nix
+++ b/pkgs/by-name/fi/filebeat8/package.nix
@@ -31,7 +31,7 @@ buildGoModule rec {
   doInstallCheck = true;
 
   passthru = {
-    updateScript = nix-update-script { extraArgs = [ "--version-regex=v(8\..*)" ]; };
+    updateScript = nix-update-script { extraArgs = [ "--version-regex=v(8\\..*)" ]; };
   };
 
   meta = {
diff --git a/pkgs/by-name/fs/fstar/package.nix b/pkgs/by-name/fs/fstar/package.nix
index 55f3433789b4..0886216122c8 100644
--- a/pkgs/by-name/fs/fstar/package.nix
+++ b/pkgs/by-name/fs/fstar/package.nix
@@ -105,7 +105,7 @@ ocamlPackages.buildDunePackage (finalAttrs: {
     updateScript = nix-update-script {
       extraArgs = [
         "--version-regex"
-        "v(\d{4}\.\d{2}\.\d{2})$"
+        "v(\\d{4}\\.\\d{2}\\.\\d{2})$"
       ];
     };
     z3 = fstarZ3;
diff --git a/pkgs/by-name/lm/lmath/package.nix b/pkgs/by-name/lm/lmath/package.nix
index 9b29d50f552d..76c9c95bba70 100644
--- a/pkgs/by-name/lm/lmath/package.nix
+++ b/pkgs/by-name/lm/lmath/package.nix
@@ -39,7 +39,7 @@ appimageTools.wrapType2 {
   passthru.updateScript = nix-update-script {
     extraArgs = [
       "--version-regex"
-      "^r([0-9\.]*)"
+      "^r([0-9.]*)"
     ];
   };
 
diff --git a/pkgs/by-name/re/rescript-language-server/package.nix b/pkgs/by-name/re/rescript-language-server/package.nix
index 8e65671dd9e7..c6ee9cbc2147 100644
--- a/pkgs/by-name/re/rescript-language-server/package.nix
+++ b/pkgs/by-name/re/rescript-language-server/package.nix
@@ -60,7 +60,7 @@ buildNpmPackage (finalAttrs: {
   passthru.updateScript = nix-update-script {
     extraArgs = [
       "--version-regex"
-      "([0-9]+\.[0-9]+\.[0-9]+)"
+      "([0-9]+\\.[0-9]+\\.[0-9]+)"
     ];
   };
 
diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
index aeb66255d668..2e2067df61e9 100644
--- a/pkgs/by-name/ze/zed-editor/package.nix
+++ b/pkgs/by-name/ze/zed-editor/package.nix
@@ -318,7 +318,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     updateScript = nix-update-script {
       extraArgs = [
         "--version-regex"
-        "^v(?!.*(?:-pre|0\.999999\.0|0\.9999-temporary)$)(.+)$"
+        "^v(?!.*(?:-pre|0\\.999999\\.0|0\\.9999-temporary)$)(.+)$"
 
         # use github releases instead of git tags
         # zed sometimes moves git tags, making them unreliable
diff --git a/pkgs/by-name/zi/zizmor/package.nix b/pkgs/by-name/zi/zizmor/package.nix
index 1804de442d30..c362bb912db1 100644
--- a/pkgs/by-name/zi/zizmor/package.nix
+++ b/pkgs/by-name/zi/zizmor/package.nix
@@ -42,7 +42,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   doInstallCheck = true;
 
   passthru.updateScript = nix-update-script {
-    extraArgs = [ "--version-regex=^v([0-9.]+\.[0-9.]+\.[0-9.])+$" ];
+    extraArgs = [ "--version-regex=^v([0-9.]+\\.[0-9.]+\\.[0-9.])+$" ];
   };
 
   meta = {
diff --git a/pkgs/games/quake2/yquake2/default.nix b/pkgs/games/quake2/yquake2/default.nix
index 9f0999136ef0..9de788e5afb8 100644
--- a/pkgs/games/quake2/yquake2/default.nix
+++ b/pkgs/games/quake2/yquake2/default.nix
@@ -58,7 +58,7 @@ let
     makeFlags = [
       "WITH_OPENAL=${lib.boolToYesNo openalSupport}"
       "WITH_SYSTEMWIDE=yes"
-      "WITH_SYSTEMDIR=$\{out}/share/games/quake2"
+      "WITH_SYSTEMDIR=\${out}/share/games/quake2"
     ];
 
     nativeBuildInputs = [ copyDesktopItems ];
