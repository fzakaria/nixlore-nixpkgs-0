From: "zendo" <linzway@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] standardnotes: fix update script
Date: Tue, 01 Dec 2026 14:28:06 +0000
Message-ID: <596127.patch.84323fea074a@nixpkgs.nixlore.dev>
In-Reply-To: <596127@nixpkgs.nixlore.dev>
References: <596127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596127/commits/84323fea074a6af41afdbbf531dccf8efa737854
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi coding agent (deepseek-v4.1-flash)
---
 pkgs/by-name/st/standardnotes/update.nix | 121 +++++++++++++----------
 1 file changed, 70 insertions(+), 51 deletions(-)

diff --git a/pkgs/by-name/st/standardnotes/update.nix b/pkgs/by-name/st/standardnotes/update.nix
index abd69308c55f..720d08054ca3 100644
--- a/pkgs/by-name/st/standardnotes/update.nix
+++ b/pkgs/by-name/st/standardnotes/update.nix
@@ -1,72 +1,91 @@
 {
-  writeScript,
+  writeShellApplication,
   lib,
   curl,
-  runtimeShell,
   jq,
   coreutils,
   moreutils,
   nix,
-  gnused,
 }:
 
-writeScript "update-standardnotes" ''
-  #!${runtimeShell}
-  PATH=${
-    lib.makeBinPath [
-      jq
-      curl
-      nix
-      coreutils
-      moreutils
-      gnused
-    ]
-  }
+# `passthru.updateScript` has to be an executable file, while
+# writeShellApplication builds a directory, hence lib.getExe.
+lib.getExe (writeShellApplication {
+  name = "update-standardnotes";
 
-  set -euo pipefail
-  set -x
+  runtimeInputs = [
+    jq
+    curl
+    nix
+    coreutils
+    moreutils
+  ];
 
-  tmpDir=$(mktemp -d)
-  srcJson=pkgs/applications/editors/standardnotes/src.json
-  jsonPath="$tmpDir"/latest
+  text = ''
+    set -x
 
-  oldVersion=$(jq -r .version < "$srcJson")
+    tmpDir=$(mktemp -d)
+    srcJson=pkgs/by-name/st/standardnotes/src.json
+    jsonPath="$tmpDir"/latest
 
-  curl https://api.github.com/repos/standardnotes/app/releases/latest > "$jsonPath"
+    oldVersion=$(jq -r .version < "$srcJson")
 
-  tagName=$(jq -r .tag_name < "$jsonPath")
+    # The upstream repo publishes one release per component (desktop, web,
+    # mobile, ...), so the newest desktop release has to be picked from the
+    # release list; the "latest" endpoint usually returns another component.
+    # Unauthenticated GitHub API requests are limited to 60 per hour; export
+    # GITHUB_TOKEN to raise that limit. xtrace is disabled here so the token
+    # does not end up in the build log.
+    set +x
+    auth=()
+    if [[ -n "''${GITHUB_TOKEN:-}" ]]; then
+      auth=(-H "Authorization: Bearer $GITHUB_TOKEN")
+    fi
+    curl --fail --silent --show-error "''${auth[@]}" \
+      "https://api.github.com/repos/standardnotes/app/releases?per_page=100" > "$tmpDir"/releases || {
+      echo "failed to fetch the release list from the GitHub API (see the curl error above; HTTP 403 means the API rate limit is exhausted)" >&2
+      exit 1
+    }
+    set -x
 
-  if [[ ! "$tagName" =~ "desktop" ]]; then
-    echo "latest release '$tagName' not a desktop release"
-    exit 1
-  fi
+    tagName=$(jq -r '
+      [.[] | select(.tag_name | startswith("@standardnotes/desktop@"))][0].tag_name // empty
+    ' < "$tmpDir"/releases)
 
-  newVersion=$(jq -r .tag_name < "$jsonPath" | sed s,@standardnotes/desktop@,,g)
+    if [[ -z "$tagName" ]]; then
+      echo "no desktop release found"
+      exit 1
+    fi
 
-  if [[ "$oldVersion" == "$newVersion" ]]; then
-    echo "version did not change"
-    exit 0
-  fi
+    jq --arg tag "$tagName" '.[] | select(.tag_name == $tag)' < "$tmpDir"/releases > "$jsonPath"
 
-  function getDownloadUrl() {
-    jq -r ".assets[] | select(.name==\"standard-notes-$newVersion-$1.deb\") | .browser_download_url" < "$jsonPath"
-  }
+    newVersion=''${tagName#@standardnotes/desktop@}
 
-  function setJsonKey() {
-    jq "$1 = \"$2\"" "$srcJson" | sponge "$srcJson"
-  }
+    if [[ "$oldVersion" == "$newVersion" ]]; then
+      echo "version did not change"
+      exit 0
+    fi
 
-  function updatePlatform() {
-    nixPlatform="$1"
-    upstreamPlatform="$2"
-    url=$(getDownloadUrl "$upstreamPlatform")
-    hash=$(nix-prefetch-url "$url" --type sha512)
-    sriHash=$(nix --extra-experimental-features nix-command hash to-sri --type sha512 $hash)
-    setJsonKey .deb[\""$nixPlatform"\"].url "$url"
-    setJsonKey .deb[\""$nixPlatform"\"].hash "$sriHash"
-  }
+    function getDownloadUrl() {
+      jq -r ".assets[] | select(.name==\"standard-notes-$newVersion-$1.deb\") | .browser_download_url" < "$jsonPath"
+    }
 
-  updatePlatform x86_64-linux linux-amd64
-  updatePlatform aarch64-linux linux-arm64
-  setJsonKey .version "$newVersion"
-''
+    function setJsonKey() {
+      jq "$1 = \"$2\"" "$srcJson" | sponge "$srcJson"
+    }
+
+    function updatePlatform() {
+      nixPlatform="$1"
+      upstreamPlatform="$2"
+      url=$(getDownloadUrl "$upstreamPlatform")
+      hash=$(nix-prefetch-url "$url" --type sha512)
+      sriHash=$(nix --extra-experimental-features nix-command hash to-sri --type sha512 "$hash")
+      setJsonKey .deb[\""$nixPlatform"\"].url "$url"
+      setJsonKey .deb[\""$nixPlatform"\"].hash "$sriHash"
+    }
+
+    updatePlatform x86_64-linux linux-amd64
+    updatePlatform aarch64-linux linux-arm64
+    setJsonKey .version "$newVersion"
+  '';
+})
