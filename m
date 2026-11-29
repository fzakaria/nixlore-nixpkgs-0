From: "shelvacu" <shelvacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] u2c: init at 2.25
Date: Sun, 29 Nov 2026 20:38:06 +0000
Message-ID: <595085.c7262237061@nixpkgs.nixlore.dev>
In-Reply-To: <595085@nixpkgs.nixlore.dev>
References: <595085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595085#issuecomment-7262237061
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The update script can query github API to see when the last change to u2c was:
```diff
diff --git i/pkgs/by-name/u2/u2c/package.nix w/pkgs/by-name/u2/u2c/package.nix
index aaf61cf797dd..2ec88a94dce9 100644
--- i/pkgs/by-name/u2/u2c/package.nix
+++ w/pkgs/by-name/u2/u2c/package.nix
@@ -5,18 +5,19 @@
   writeShellApplication,
   lib,
   curl,
-  git,
+  jq,
+  nix,
   common-updater-scripts,
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "u2c";
-  version = "2.25";
+  version = "2.25-unstable-2026-10-05";
 
   src = fetchFromGitHub {
     owner = "9001";
     repo = "copyparty";
-    rev = "5a2d8e02137078eb97b0268c73ca8665307e1497";
-    hash = "sha256-lyhyE184BmQ1VvTeTAa6BCbxH2/45YCaNUqGs6V1AjQ=";
+    rev = "64f574fe94d5138544b34bb899324a7aa8405e2c";
+    hash = "sha256-X0+ZpUlZg9PKnbG6anpDkux3cJwJ6vKNwp58W2I1ysw=";
   };
 
   dontConfigure = true;
@@ -39,19 +40,12 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
     runtimeInputs = [
       curl
-      git
+      jq
+      nix
       common-updater-scripts
     ];
 
-    text = ''
-      ${builtins.readFile ./update.sh}
-
-      update-source-version \
-        "$UPDATE_NIX_ATTR_PATH" \
-        "$version" \
-        --rev="$rev" \
-        --print-changes
-    '';
+    text = builtins.readFile ./update.sh;
   });
 
   __structuredAttrs = true;
diff --git i/pkgs/by-name/u2/u2c/update.sh w/pkgs/by-name/u2/u2c/update.sh
index 3ce133a3057e..2b31e60939f2 100644
--- i/pkgs/by-name/u2/u2c/update.sh
+++ w/pkgs/by-name/u2/u2c/update.sh
@@ -1,29 +1,39 @@
 #!/usr/bin/env bash
 set -euo pipefail
 
-repo="https://github.com/9001/copyparty.git"
-branch="hovudstraum"
+attr="$UPDATE_NIX_ATTR_PATH"
 
-rev="$(git ls-remote "$repo" "refs/heads/$branch" | cut -f1)"
+curl_args=(-fsSL)
+if [[ -n "${GITHUB_TOKEN:-}" ]]; then
+  curl_args+=(-H "Authorization: Bearer $GITHUB_TOKEN")
+fi
 
-if [[ -z "$rev" ]]; then
-  echo "Could not determine latest commit" >&2
-  exit 1
+commit="$(
+  curl "${curl_args[@]}" \
+    "https://api.github.com/repos/9001/copyparty/commits?sha=hovudstraum&path=bin/u2c.py&per_page=1" |
+    jq -r '.[0] | .sha + " " + .commit.committer.date[:10]'
+)"
+read -r rev date <<<"$commit"
+
+old_rev="$(nix-instantiate --eval -A "$attr.src.rev" | tr -d '"')"
+if [[ "$rev" == "$old_rev" ]]; then
+  echo "u2c.py unchanged since $rev" >&2
+  echo "[]"
+  exit 0
 fi
 
-version="$(
-  curl -fsSL \
-    "https://raw.githubusercontent.com/9001/copyparty/$rev/bin/u2c.py" |
-    sed -nE 's/^S_VERSION = "([^"]+)"/\1/p' |
+s_version="$(
+  curl "${curl_args[@]}" "https://raw.githubusercontent.com/9001/copyparty/$rev/bin/u2c.py" |
+    sed -nE 's/^S_VERSION = "([^"]+)"$/\1/p' |
     head -n1
 )"
 
-if [[ -z "$version" ]]; then
-  echo "Could not extract u2c version" >&2
+if [[ -z "$s_version" ]]; then
+  echo "Could not extract S_VERSION from u2c.py at $rev" >&2
   exit 1
 fi
 
-echo "Updating u2c to $version ($rev)"
-
-export version
-export rev
+update-source-version "$attr" "$s_version-unstable-$date" \
+  --rev="$rev" \
+  --ignore-same-version \
+  --print-changes
```
