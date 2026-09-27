From: =?utf-8?q?Edward_Tj=C3=B6rnhammar?= <ed@cflags.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/i2pd: make config check optional
Date: Sun, 27 Sep 2026 21:40:34 +0000
Message-ID: <567663.patch.506cd1689e8b@nixpkgs.nixlore.dev>
In-Reply-To: <567663@nixpkgs.nixlore.dev>
References: <567663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567663/commits/506cd1689e8b5b02d3ba039ef2446d56e3b913a6
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The configuration check starts i2pd and can error on valid configurations whose
listen addresses are absent from the builder.

This adds services.i2pd.checkConfig, defaulting to true, to avoid building
local-only address substitutions in the config check.

Also adding myself as a maintainer.
---
 nixos/modules/services/networking/i2pd.nix | 83 +++++++++++++---------
 1 file changed, 48 insertions(+), 35 deletions(-)

diff --git a/nixos/modules/services/networking/i2pd.nix b/nixos/modules/services/networking/i2pd.nix
index 74d2c178d154..d204022c1f79 100644
--- a/nixos/modules/services/networking/i2pd.nix
+++ b/nixos/modules/services/networking/i2pd.nix
@@ -151,6 +151,16 @@ in
     {
       enable = lib.mkEnableOption "`i2pd` (I2P network router)";
       package = lib.mkPackageOption pkgs "i2pd" { };
+      checkConfig = lib.mkOption {
+        type = types.bool;
+        default = true;
+        description = ''
+          Whether to check the configuration at build time by starting i2pd.
+
+          i2pd has no parse-only mode, so this check can fail when configured
+          listen addresses are unavailable in the build environment.
+        '';
+      };
       gracefulShutdown = lib.mkEnableOption "" // {
         description = ''
           If true, i2pd will wait for transit connections to close.
@@ -475,41 +485,43 @@ in
           '';
     in
     lib.mkIf cfg.enable {
-      system.checks = lib.optional (with pkgs.stdenv; buildPlatform.system == hostPlatform.system) (
-        pkgs.runCommand "services.i2pd.check-i2pd.conf" { }
-          # sh
-          ''
-            set -euo pipefail
-            i2pd="${lib.getExe cfg.package}"
-            conf="${i2pdCheckedConfig.conf}"
-            tunconf="${i2pdCheckedConfig.tunconf}"
-
-            opts="$("$i2pd" --help | grep -Eo "^  --\S*port(udp)? arg" | sed "s/ arg\$/=0/g")"
-
-            echo Checking "$conf"
-            ok=
-            while read line; do
-              case "$line" in
-                *none*i2pd*starting...*)
-                  [[ -z "$ok" ]] && ok=1
-                  kill -s INT $(cat pidfile)
-                  ;;
-                *critical*)
-                  ok=0
-                  ;;
-              esac
-            done < <(
-              "$i2pd" \
-                --pidfile=pidfile --loglevel=critical --datadir=datadir \
-                --conf="$conf" --tunconf="$tunconf" \
-                $opts 2>&1 \
-                | tee /dev/stderr
-            )
-            [[ "$ok" != "1" ]] && exit 1
-
-            touch $out
-          ''
-      );
+      system.checks =
+        lib.optional (cfg.checkConfig && (with pkgs.stdenv; buildPlatform.system == hostPlatform.system))
+          (
+            pkgs.runCommand "services.i2pd.check-i2pd.conf" { }
+              # sh
+              ''
+                set -euo pipefail
+                i2pd="${lib.getExe cfg.package}"
+                conf="${i2pdCheckedConfig.conf}"
+                tunconf="${i2pdCheckedConfig.tunconf}"
+
+                opts="$("$i2pd" --help | grep -Eo "^  --\S*port(udp)? arg" | sed "s/ arg\$/=0/g")"
+
+                echo Checking "$conf"
+                ok=
+                while read line; do
+                  case "$line" in
+                    *none*i2pd*starting...*)
+                      [[ -z "$ok" ]] && ok=1
+                      kill -s INT $(cat pidfile)
+                      ;;
+                    *critical*)
+                      ok=0
+                      ;;
+                  esac
+                done < <(
+                  "$i2pd" \
+                    --pidfile=pidfile --loglevel=critical --datadir=datadir \
+                    --conf="$conf" --tunconf="$tunconf" \
+                    $opts 2>&1 \
+                    | tee /dev/stderr
+                )
+                [[ "$ok" != "1" ]] && exit 1
+
+                touch $out
+              ''
+          );
 
       systemd.services.i2pd = {
         description = "Minimal I2P router";
@@ -576,6 +588,7 @@ in
     maintainers = with lib.maintainers; [
       N4CH723HR3R
       one-d-wide
+      edwtjo
     ];
   };
 }
