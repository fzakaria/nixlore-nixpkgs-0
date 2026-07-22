From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ngrok: update without separate versions.json
Date: Wed, 22 Jul 2026 13:01:16 +0000
Message-ID: <544548.patch.238fe1feccc6@nixpkgs.nixlore.dev>
In-Reply-To: <544548@nixpkgs.nixlore.dev>
References: <544548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544548/commits/238fe1feccc68419ddc2bdded35cf55f458db1a8
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows reusing the systems from updating into platforms: no need to
rely on the too widely defined `unix` platform and only allow platforms
that are actually supplied in sources.
---
 pkgs/by-name/ng/ngrok/package.nix   | 48 ++++++++--------
 pkgs/by-name/ng/ngrok/update.sh     | 85 ++++++++++++++++++++---------
 pkgs/by-name/ng/ngrok/versions.json | 38 -------------
 3 files changed, 82 insertions(+), 89 deletions(-)
 delete mode 100644 pkgs/by-name/ng/ngrok/versions.json

diff --git a/pkgs/by-name/ng/ngrok/package.nix b/pkgs/by-name/ng/ngrok/package.nix
index a2f5fc51df92..6bf1f1646a36 100644
--- a/pkgs/by-name/ng/ngrok/package.nix
+++ b/pkgs/by-name/ng/ngrok/package.nix
@@ -6,35 +6,31 @@
 }:
 
 let
-  versions = lib.importJSON ./versions.json;
-  arch =
-    if stdenv.hostPlatform.isi686 then
-      "386"
-    else if stdenv.hostPlatform.isx86_64 then
-      "amd64"
-    else if stdenv.hostPlatform.isAarch32 then
-      "arm"
-    else if stdenv.hostPlatform.isAarch64 then
-      "arm64"
-    else
-      throw "Unsupported architecture";
-  os =
-    if stdenv.hostPlatform.isLinux then
-      "linux"
-    else if stdenv.hostPlatform.isDarwin then
-      "darwin"
-    else
-      throw "Unsupported os";
-  versionInfo = versions."${os}-${arch}";
-  inherit (versionInfo) version sha256 url;
-
+  version = "3.39.9";
+  sources = {
+    i686-linux = fetchurl {
+      url = "https://bin.ngrok.com/a/hFGVDX3b1g9/ngrok-v3-3.39.9-linux-386";
+      hash = "sha256-D4OW6ByClQBO1YtBgydamen19DM5KXsqsgDU954Xtg8=";
+    };
+    x86_64-linux = fetchurl {
+      url = "https://bin.ngrok.com/a/58nxNCjvFS5/ngrok-v3-3.39.9-linux-amd64";
+      hash = "sha256-0mw/peLKVlzudwAekqGUDr7Lzwz54vitQxmkKaqhvz8=";
+    };
+    aarch64-linux = fetchurl {
+      url = "https://bin.ngrok.com/a/7VJKVAoYV2h/ngrok-v3-3.39.9-linux-arm64";
+      hash = "sha256-FEpZp6Fq02eH57VKa/5qdpuCcAECqavtOzdO5Q3eYXk=";
+    };
+    aarch64-darwin = fetchurl {
+      url = "https://bin.ngrok.com/a/j4HD3vGPY91/ngrok-v3-3.39.9-darwin-arm64";
+      hash = "sha256-DsgC5RJWa67rcOdkgwtB737uSnywdAfSCYvjtY1tojY=";
+    };
+  };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "ngrok";
   inherit version;
 
-  # run ./update
-  src = fetchurl { inherit sha256 url; };
+  src = sources.${stdenv.hostPlatform.system};
 
   sourceRoot = ".";
 
@@ -57,6 +53,8 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru = {
+    platforms = builtins.attrNames sources;
+    inherit sources;
     updateScript = ./update.sh;
     tests.version = testers.testVersion { package = finalAttrs.finalPackage; };
   };
@@ -71,7 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://ngrok.com/docs/agent/changelog/";
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = lib.licenses.unfree;
-    platforms = lib.platforms.unix;
+    platforms = builtins.attrNames sources;
     maintainers = with lib.maintainers; [
       bobvanderlinden
       brodes
diff --git a/pkgs/by-name/ng/ngrok/update.sh b/pkgs/by-name/ng/ngrok/update.sh
index c1042114ba2b..ac64d8aabf8d 100755
--- a/pkgs/by-name/ng/ngrok/update.sh
+++ b/pkgs/by-name/ng/ngrok/update.sh
@@ -1,34 +1,67 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p jq xh
+#!nix-shell -i bash -p common-updater-scripts jq nix xh
 
 set -eu -o pipefail
 
-cd "$(dirname "${BASH_SOURCE[0]}")"
+script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
+nixpkgs_root="$(cd "$script_dir/../../../../" && pwd)"
+cd "$nixpkgs_root"
 
 get_download_info() {
-    xh --json \
-        https://update.ngrok-agent.com/check \
-        'Accept:application/json; q=1; version=1; charset=utf-8' \
-        'Content-Type:application/json; charset=utf-8' \
-        app_id=app_c3U4eZcDbjV \
-        channel=stable \
-        os="$1" \
-        goarm= \
-        arch="$2" |
-        jq --arg sys "$1-$2" '{
-        sys: $sys,
-        url: .download_url,
-        sha256: .checksum,
-        version: .release.version
-    }'
+  platform="$1"
+  os="${platform#*-}"
+  arch="${platform%%-*}"
+
+  case "$arch" in
+    i686)
+      arch="386"
+      ;;
+    x86_64)
+      arch="amd64"
+      ;;
+    aarch64)
+      arch="arm64"
+      ;;
+    *)
+      echo "unsupported architecture in platform: $platform" >&2
+      exit 1
+      ;;
+  esac
+
+  xh --json \
+    --ignore-stdin \
+    https://update.ngrok-agent.com/check \
+    'Accept:application/json; q=1; version=1; charset=utf-8' \
+    'Content-Type:application/json; charset=utf-8' \
+    app_id=app_c3U4eZcDbjV \
+    channel=stable \
+    os="$os" \
+    goarm= \
+    arch="$arch" | jq --raw-output '.release.version + " " + .download_url + " " + .checksum'
 }
 
-(
-    get_download_info linux 386
-    get_download_info linux amd64
-    get_download_info linux arm
-    get_download_info linux arm64
-    get_download_info darwin amd64
-    get_download_info darwin arm64
-) | jq --slurp 'map ({ (.sys): . }) | add' \
-    >versions.json
+latest_version=
+
+while read -r platform; do
+  read -r version url checksum < <(get_download_info "$platform")
+
+  hash="$(nix hash convert --hash-algo sha256 --to sri "$checksum")"
+
+  if [[ -z "$latest_version" ]]; then
+    latest_version="$version"
+  elif [[ "$latest_version" != "$version" ]]; then
+    echo "mismatched versions detected: $latest_version and $version" >&2
+    exit 1
+  fi
+
+  update-source-version ngrok "$version" "$hash" "$url" --version-key="version" --ignore-same-version --ignore-same-hash --system="$platform" --source-key="sources.$platform" --file="pkgs/by-name/ng/ngrok/package.nix"
+done < <(
+  nix eval --raw --impure --expr "let pkgs = import $nixpkgs_root {}; in builtins.concatStringsSep \"\\n\" pkgs.ngrok.passthru.platforms"
+)
+
+if [[ -z "$latest_version" ]]; then
+  echo "failed to determine latest version" >&2
+  exit 1
+fi
+
+echo "latest  version: $latest_version"
diff --git a/pkgs/by-name/ng/ngrok/versions.json b/pkgs/by-name/ng/ngrok/versions.json
deleted file mode 100644
index d0652abc5fee..000000000000
--- a/pkgs/by-name/ng/ngrok/versions.json
+++ /dev/null
@@ -1,38 +0,0 @@
-{
-  "linux-386": {
-    "sys": "linux-386",
-    "url": "https://bin.ngrok.com/a/5AtU98awTaa/ngrok-v3-3.39.5-linux-386",
-    "sha256": "6aa61bedebbe653013856ce21d0548fbc3448ed1c5832a934e650a9163f23ad5",
-    "version": "3.39.5"
-  },
-  "linux-amd64": {
-    "sys": "linux-amd64",
-    "url": "https://bin.ngrok.com/a/cB2psTgibNx/ngrok-v3-3.39.5-linux-amd64",
-    "sha256": "1488d85d044c0d0b89105881c75ab3f918c58f6b398645835213505f279218e5",
-    "version": "3.39.5"
-  },
-  "linux-arm": {
-    "sys": "linux-arm",
-    "url": "https://bin.ngrok.com/a/hwheiurqdR4/ngrok-v3-3.39.5-linux-arm",
-    "sha256": "075983ff3a5663483f3ed52e4fb6c6642d3be4f829bd24b54f07b3493ca5a84a",
-    "version": "3.39.5"
-  },
-  "linux-arm64": {
-    "sys": "linux-arm64",
-    "url": "https://bin.ngrok.com/a/mVUZcKSXYG5/ngrok-v3-3.39.5-linux-arm64",
-    "sha256": "5ce6dc3b2fd96f0de3ee481a46da0d8f4b2304a57d922a3cc0ed2eaa303d3d83",
-    "version": "3.39.5"
-  },
-  "darwin-amd64": {
-    "sys": "darwin-amd64",
-    "url": "https://bin.ngrok.com/a/dk3BUFutK45/ngrok-v3-3.39.5-darwin-amd64",
-    "sha256": "f0eabc3ac471d82761757c9a32c2482e020e89360f0dd0fafa03c65a3dd8240f",
-    "version": "3.39.5"
-  },
-  "darwin-arm64": {
-    "sys": "darwin-arm64",
-    "url": "https://bin.ngrok.com/a/hem5SxTwypP/ngrok-v3-3.39.5-darwin-arm64",
-    "sha256": "e05361eb605cbb794aa3a0805d3e345c674266117ae72d300442c4d8b0166ef2",
-    "version": "3.39.5"
-  }
-}
