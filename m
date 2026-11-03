From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] session-desktop: 1.18.1 -> 1.18.3; clean up
Date: Tue, 03 Nov 2026 17:13:45 +0000
Message-ID: <582753.patch.b71c2b9668f4@nixpkgs.nixlore.dev>
In-Reply-To: <582753@nixpkgs.nixlore.dev>
References: <582753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582753/commits/b71c2b9668f4d5aeb1bbc26344c6a25bd4cce5ef
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../add-pnpm-tarball-integrities.patch        | 28 +++---
 pkgs/by-name/se/session-desktop/fake-git.sh   | 74 ----------------
 pkgs/by-name/se/session-desktop/package.nix   | 85 ++++++-------------
 3 files changed, 38 insertions(+), 149 deletions(-)
 delete mode 100644 pkgs/by-name/se/session-desktop/fake-git.sh

diff --git a/pkgs/by-name/se/session-desktop/add-pnpm-tarball-integrities.patch b/pkgs/by-name/se/session-desktop/add-pnpm-tarball-integrities.patch
index 83bc69d02c61..3f22d2e8d8bf 100644
--- a/pkgs/by-name/se/session-desktop/add-pnpm-tarball-integrities.patch
+++ b/pkgs/by-name/se/session-desktop/add-pnpm-tarball-integrities.patch
@@ -1,44 +1,44 @@
 --- a/pnpm-lock.yaml
 +++ b/pnpm-lock.yaml
-@@ -1160 +1160 @@
+@@ -1164 +1164 @@
 -    resolution: {tarball: https://github.com/session-foundation/session-emoji-mart/releases/download/v5.6.0/emoji-mart-data-v1.2.1.tgz}
 +    resolution: {integrity: sha512-JR40zY+VXUMdI9itDS8PGJK8ThRpxKb2eL4lHv/uUFVHdqt2GdBNj1mhKg1RiAqq4/MZDQYQyia8kxDX/TsdtA==, tarball: https://github.com/session-foundation/session-emoji-mart/releases/download/v5.6.0/emoji-mart-data-v1.2.1.tgz}
-@@ -1164 +1164 @@
+@@ -1168 +1168 @@
 -    resolution: {tarball: https://github.com/session-foundation/session-emoji-mart/releases/download/v5.6.0/emoji-mart-react-v1.1.1.tgz}
 +    resolution: {integrity: sha512-yysTeYN2fOaK9e9rgohm7UiDnVaX5DFooQziHKutRL/m44AILqqpbgwzNDsHt5Q+E7kF/tIO09O0OHWbAEWHkg==, tarball: https://github.com/session-foundation/session-emoji-mart/releases/download/v5.6.0/emoji-mart-react-v1.1.1.tgz}
-@@ -1223 +1223 @@
+@@ -1383 +1383 @@
 -    resolution: {tarball: https://github.com/session-foundation/sharp/releases/download/v0.34.5/img-sharp-darwin-arm64-0.34.5.tgz}
 +    resolution: {integrity: sha512-0OrdgJ6O6iS3EJwhqIBKUCgFlXGj+IuTehPtkents2kfg7Bi6rOgxEH4E1tPBaPAvO1ot0np/DbJ5a8yTqxUEQ==, tarball: https://github.com/session-foundation/sharp/releases/download/v0.34.5/img-sharp-darwin-arm64-0.34.5.tgz}
-@@ -1230 +1230 @@
+@@ -1390 +1390 @@
 -    resolution: {tarball: https://github.com/session-foundation/sharp/releases/download/v0.34.5/img-sharp-darwin-x64-0.34.5.tgz}
 +    resolution: {integrity: sha512-lDdMW6VAz8/lCLRVsdbepsqqohxpJqXDYxU6xHU+amtI9eE16VTqdMdTBU3cc3PqTWF/rX1qhIIi5UbhB69i+w==, tarball: https://github.com/session-foundation/sharp/releases/download/v0.34.5/img-sharp-darwin-x64-0.34.5.tgz}
-@@ -1237 +1237 @@
+@@ -1397 +1397 @@
 -    resolution: {tarball: https://github.com/session-foundation/sharp-libvips/releases/download/v1.2.4/sharp-libvips-darwin-arm64-1.2.4.tar.gz}
 +    resolution: {integrity: sha512-29f2Pg9m4JrkDn6Zw7bM8egPFfFVg6csVZt+CHvkjsEcxa86g9zFdsOOCiezlqeLx1Q8TtmzY5Qb1v7YAJd+ug==, tarball: https://github.com/session-foundation/sharp-libvips/releases/download/v1.2.4/sharp-libvips-darwin-arm64-1.2.4.tar.gz}
-@@ -1243 +1243 @@
+@@ -1403 +1403 @@
 -    resolution: {tarball: https://github.com/session-foundation/sharp-libvips/releases/download/v1.2.4/sharp-libvips-darwin-x64-1.2.4.tar.gz}
 +    resolution: {integrity: sha512-kKENFPJsmcCApNQCClvu/CBfNZ2F3D7ne8QVfTQCNd4xOTAqbUSJIWjWk/O+8isR+Z7cRJel4bbDPkIPcAHfCg==, tarball: https://github.com/session-foundation/sharp-libvips/releases/download/v1.2.4/sharp-libvips-darwin-x64-1.2.4.tar.gz}
-@@ -1249 +1249 @@
+@@ -1409 +1409 @@
 -    resolution: {tarball: https://github.com/session-foundation/sharp-libvips/releases/download/v1.2.4/sharp-libvips-linux-arm64-1.2.4.tar.gz}
 +    resolution: {integrity: sha512-yO7Tjt8yDg7gD0nco7MTkmn47JVRS+NvES4kDYleommmyZpyXIFSqxn1uej80O9+HJrBZNCI3joIb8UoyFkDIw==, tarball: https://github.com/session-foundation/sharp-libvips/releases/download/v1.2.4/sharp-libvips-linux-arm64-1.2.4.tar.gz}
-@@ -1255 +1255 @@
+@@ -1415 +1415 @@
 -    resolution: {tarball: https://github.com/session-foundation/sharp-libvips/releases/download/v1.2.4/sharp-libvips-linux-sse2-x64-1.2.4.tar.gz}
 +    resolution: {integrity: sha512-uEDadTSKFHrkW+spQBKEE+cIBGA7niUbAs0tdpmiWsXnFjvcmPlNM6vBikDcgUtkor7I1hS2OFWUusJhjO6kew==, tarball: https://github.com/session-foundation/sharp-libvips/releases/download/v1.2.4/sharp-libvips-linux-sse2-x64-1.2.4.tar.gz}
-@@ -1261 +1261 @@
+@@ -1421 +1421 @@
 -    resolution: {tarball: https://github.com/session-foundation/sharp-libvips/releases/download/v1.2.4/sharp-libvips-linux-x64-1.2.4.tar.gz}
 +    resolution: {integrity: sha512-2BRxNvxW4ZmjilIsS2MPBygl6PAQVFc2GE0+4bFrtUuVuMJG/+xwstfBIHWVzZY8zc436RFNlg11uIxMIy7WcQ==, tarball: https://github.com/session-foundation/sharp-libvips/releases/download/v1.2.4/sharp-libvips-linux-x64-1.2.4.tar.gz}
-@@ -1267 +1267 @@
+@@ -1427 +1427 @@
 -    resolution: {tarball: https://github.com/session-foundation/sharp/releases/download/v0.34.5/img-sharp-linux-arm64-0.34.5.tgz}
 +    resolution: {integrity: sha512-yffSwlxntiFtk4rcAZDRdX6nMTfW7W4W8+tEOYLSYYwzmPGaRo1uLsKxJQZs1a02HXD1ToXs1mx6KItMY78SQw==, tarball: https://github.com/session-foundation/sharp/releases/download/v0.34.5/img-sharp-linux-arm64-0.34.5.tgz}
-@@ -1274 +1274 @@
+@@ -1434 +1434 @@
 -    resolution: {tarball: https://github.com/session-foundation/sharp/releases/download/v0.34.5/img-sharp-linux-sse2-x64-0.34.5.tgz}
 +    resolution: {integrity: sha512-Is4HvNKBGw2wIJuyO9zxmDnpO+AAOitAMXw44ioasiDSi1haOBH6knGu4pII0zwzX2XjR+Wp3OyksXZ43xqFcw==, tarball: https://github.com/session-foundation/sharp/releases/download/v0.34.5/img-sharp-linux-sse2-x64-0.34.5.tgz}
-@@ -1281 +1281 @@
+@@ -1441 +1441 @@
 -    resolution: {tarball: https://github.com/session-foundation/sharp/releases/download/v0.34.5/img-sharp-linux-x64-0.34.5.tgz}
 +    resolution: {integrity: sha512-Lta92mZ5KsN1GmAdQSfpIXxRy44TSY6ZUIKaTPw0LSUl3LtrqPeMJAHLulZpEBRLBh6lW/Cv0AENtvWEVZtu1A==, tarball: https://github.com/session-foundation/sharp/releases/download/v0.34.5/img-sharp-linux-x64-0.34.5.tgz}
-@@ -1288 +1288 @@
+@@ -1448 +1448 @@
 -    resolution: {tarball: https://github.com/session-foundation/sharp/releases/download/v0.34.5/img-sharp-win32-x64-0.34.5.tgz}
 +    resolution: {integrity: sha512-NkWwtSB5y/F3ACj3cW284BhgXsP2KIdW8k0WWj4hqGGbZd3lE5zpcZYdcZjvOPQQkSSX2ePw88PQ5WrK2llCHQ==, tarball: https://github.com/session-foundation/sharp/releases/download/v0.34.5/img-sharp-win32-x64-0.34.5.tgz}
-@@ -5209 +5209 @@
+@@ -5351 +5351 @@
 -    resolution: {tarball: https://github.com/session-foundation/sharp/releases/download/v0.34.5/sharp-0.34.5.tgz}
 +    resolution: {integrity: sha512-sW1/dqImBRgiIdVf3ku68Ci6aFA2s1fXzEBDYxuuXZQwwWarAJZOzoFCXhWs5XGepLfrQ+T//jaxYqgPgkHQmA==, tarball: https://github.com/session-foundation/sharp/releases/download/v0.34.5/sharp-0.34.5.tgz}
diff --git a/pkgs/by-name/se/session-desktop/fake-git.sh b/pkgs/by-name/se/session-desktop/fake-git.sh
deleted file mode 100644
index 088c718c0f84..000000000000
--- a/pkgs/by-name/se/session-desktop/fake-git.sh
+++ /dev/null
@@ -1,74 +0,0 @@
-if [ "$1" != "rev-parse" ]; then
-  echo "$@" >&2
-  exit 1
-fi
-shift
-
-short=0
-shortlen=7
-ref=
-while [ $# -gt 0 ]; do
-  case "$1" in
-    --short)
-      short=1
-      if [ $# -gt 1 ] && [ "$2" -eq "$2" ] 2>/dev/null; then
-        shortlen=$2
-        shift
-      else
-        shortlen=7
-      fi
-      ;;
-    --short=*)
-      short=1
-      shortlen=''${1#--short=}
-      ;;
-    --is-inside-work-tree)
-      echo true
-      exit 0
-      ;;
-    HEAD|HEAD:*)
-      ref=$1
-      ;;
-    *)
-      echo "rev-parse $@" >&2
-      exit 1
-      ;;
-  esac
-  shift
-done
-
-if [ -z "$ref" ]; then
-  echo "rev-parse" >&2
-  exit 1
-fi
-
-case "$ref" in
-  HEAD)
-    path=$(pwd)
-    hash=
-    while [ "$path" != "/" ]; do
-      if [ -f "$path/.gitrev" ]; then
-        hash=$(cat "$path/.gitrev")
-        break
-      fi
-      path=$(dirname "$path")
-    done
-    ;;
-  HEAD:*)
-    subpath=''${ref#HEAD:}
-    if [ -f "$PWD/$subpath/.gitrev" ]; then
-      hash=$(cat "$PWD/$subpath/.gitrev")
-    fi
-    ;;
-esac
-
-if [ -z "$hash" ]; then
-  echo "rev-parse $ref" >&2
-  exit 1
-fi
-
-if [ "$short" -eq 1 ]; then
-  printf '%s\n' "$(printf '%s' "$hash" | cut -c1-"$shortlen")"
-else
-  printf '%s\n' "$hash"
-fi
diff --git a/pkgs/by-name/se/session-desktop/package.nix b/pkgs/by-name/se/session-desktop/package.nix
index a7b36d1afd3e..fd7797fa26d7 100644
--- a/pkgs/by-name/se/session-desktop/package.nix
+++ b/pkgs/by-name/se/session-desktop/package.nix
@@ -2,7 +2,6 @@
   lib,
   fetchFromGitHub,
   makeDesktopItem,
-  writeShellScriptBin,
   copyDesktopItems,
   stdenv,
   makeWrapper,
@@ -13,7 +12,6 @@
   nodejs,
   electron,
   jq,
-  tsx,
   python3,
   cmake,
   xcodebuild,
@@ -24,33 +22,18 @@
 let
   pnpm = pnpm_10;
 
-  fake-git = writeShellScriptBin "git" (lib.readFile ./fake-git.sh);
-
   libsession-util-nodejs = stdenv.mkDerivation (finalAttrs: {
     pname = "libsession-util-nodejs";
-    version = "0.6.17"; # find version in pnpm-lock.yaml
+    version = "0.7.5"; # find version in pnpm-lock.yaml
     src = fetchFromGitHub {
       owner = "session-foundation";
       repo = "libsession-util-nodejs";
       tag = "v${finalAttrs.version}";
       fetchSubmodules = true;
-      deepClone = true; # need git rev for all submodules
-      hash = "sha256-j7smb0Rgjdqs4l3ahUV2bFXyvieV6Mcoti6wjSRovLo=";
-      # fetchgit is not reproducible with deepClone + fetchSubmodules:
-      # https://github.com/NixOS/nixpkgs/issues/100498
-      postFetch = ''
-        find $out -name .git -type d -prune | while read -r gitdir; do
-          pushd "$(dirname "$gitdir")"
-          git rev-parse HEAD > .gitrev
-          popd
-        done
-        find $out -name .git -type d -prune -exec rm -rf {} +
-      '';
+      hash = "sha256-jM070usyclJp59E/AIRu7IYGjIEFPJXCcL9SeYPwLgI=";
     };
 
-    postPatch = ''
-      sed -i -E 's/--runtime-version=[^[:space:]]*/--runtime-version=${electron.version}/' package.json
-    '';
+    env.LIBSESSION_RUNTIME_VERSION = electron.version;
 
     nativeBuildInputs = [
       pnpmConfigHook
@@ -58,7 +41,6 @@ let
       nodejs
       cmake
       python3
-      fake-git # used in update_version.sh, libsession-util/external/oxen-libquic/cmake/check_submodule.cmake, etc.
     ];
 
     dontUseCmakeConfigure = true;
@@ -66,8 +48,8 @@ let
     pnpmDeps = fetchPnpmDeps {
       inherit (finalAttrs) pname version src;
       inherit pnpm;
-      fetcherVersion = 3;
-      hash = "sha256-oadNQJsSmwR/ADWO6Zu+Ji3CwkwupmQFX8OfUgKDtEU=";
+      fetcherVersion = 4;
+      hash = "sha256-e5gB/8P/OrgfR4T/xwE2QdUCu+A2sC34qrJoCuPdgdY=";
     };
 
     preBuild = ''
@@ -88,9 +70,9 @@ let
     installPhase = ''
       runHook preInstall
 
-      mkdir -p $out/lib/node_modules
-      cp -r . $out/lib/node_modules/libsession_util_nodejs
-      # TODO: clean up unnecessary files
+      mkdir -p $out/build/Release
+      cp -r package.json index.js index.d.ts types $out
+      cp build/Release/libsession_util_nodejs.node $out/build/Release
 
       runHook postInstall
     '';
@@ -106,30 +88,14 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "session-desktop";
-  version = "1.18.1";
-  src =
-    (fetchFromGitHub {
-      owner = "session-foundation";
-      repo = "session-desktop";
-      tag = "v${finalAttrs.version}";
-      fetchSubmodules = true;
-      leaveDotGit = true;
-      postFetch = ''
-        pushd $out
-        git rev-parse HEAD > .gitrev
-        rm -rf .git
-        popd
-      '';
-      hash = "sha256-z60TQuZHrg7PW3CkNSvsWuYKoMW5ACJNf9I/R+wR4e8=";
-    }).overrideAttrs
-      (oldAttrs: {
-        # https://github.com/NixOS/nixpkgs/issues/195117#issuecomment-1410398050
-        env = oldAttrs.env or { } // {
-          GIT_CONFIG_COUNT = 1;
-          GIT_CONFIG_KEY_0 = "url.https://github.com/.insteadOf";
-          GIT_CONFIG_VALUE_0 = "git@github.com:";
-        };
-      });
+  version = "1.18.3";
+  src = fetchFromGitHub {
+    owner = "session-foundation";
+    repo = "session-desktop";
+    tag = "v${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-yhiQaqpuglaIoEwJeq4tgyVj5Cz+8xxhMaAmSxI+xdA=";
+  };
 
   # This upstream release's lockfile lacks integrity fields required by pnpm >= 10.34.1.
   # Remove this packaging patch when updating to a source lockfile that includes them.
@@ -139,9 +105,6 @@ stdenv.mkDerivation (finalAttrs: {
     # too restrictive Node version requirement
     jq 'del(.engines)' package.json > package.json.new
     mv package.json.new package.json
-
-    # use tsx from nixpkgs instead of using pnpx to download it
-    substituteInPlace package.json --replace-fail 'pnpx tsx' '${lib.getExe tsx}'
   '';
 
   nativeBuildInputs = [
@@ -152,7 +115,6 @@ stdenv.mkDerivation (finalAttrs: {
     nodejs
     jq
     python3
-    fake-git # see build/updateLocalConfig.js
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     cctools # provides libtool needed for better-sqlite3
@@ -174,8 +136,8 @@ stdenv.mkDerivation (finalAttrs: {
       version
       ;
     inherit pnpm;
-    fetcherVersion = 3;
-    hash = "sha256-OHCiE2FtbQT0zo88n4aABnLS2gpi33rDCSMNc2FJLVc=";
+    fetcherVersion = 4;
+    hash = "sha256-lzuQCWsWYWNmGg+9xPrORbC06ECk7haGHbjlFeUb6Bo=";
   };
 
   buildPhase = ''
@@ -187,10 +149,8 @@ stdenv.mkDerivation (finalAttrs: {
     libsession_util_nodejs_path=$(readlink -f node_modules/libsession_util_nodejs)
     rm -r $libsession_util_nodejs_path
     pnpm rebuild --verbose
-    rm -r $libsession_util_nodejs_path
-    cp -r "${finalAttrs.passthru.libsession-util-nodejs}/lib/node_modules/libsession_util_nodejs" $libsession_util_nodejs_path
-    chmod -R +w $libsession_util_nodejs_path
-    rm -r $libsession_util_nodejs_path/node_modules
+    rm -rf $libsession_util_nodejs_path
+    cp -r --no-preserve=mode ${libsession-util-nodejs} $libsession_util_nodejs_path
 
     # some important things that did not run because of --ignore-scripts
     pnpm run postinstall
@@ -203,10 +163,13 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
+    CI=true pnpm prune --prod --ignore-scripts
+    rm -rf app/node_modules
+
     phome=$out/lib/node_modules/session-desktop
     mkdir -p $(dirname $phome)
     cp -r app $phome
-    cp -r node_modules $phome # TODO: exclude unnecessary files
+    cp -r node_modules $phome
     cp package.json $phome
 
     makeWrapper ${lib.getExe electron} $out/bin/session-desktop \
