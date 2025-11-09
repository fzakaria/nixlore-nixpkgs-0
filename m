From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] itsycal: 0.15.7 -> 0.15.8
Date: Sun, 09 Nov 2025 21:08:05 +0000
Message-ID: <457210.rc2508326282@nixpkgs.nixlore.dev>
In-Reply-To: <457210.patch.9773c37a2fad@nixpkgs.nixlore.dev>
References: <457210@nixpkgs.nixlore.dev> <457210.patch.9773c37a2fad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457210#discussion_r2508326282
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/it/itsycal/update.sh b/pkgs/by-name/it/itsycal/update.sh
> @@ -0,0 +1,34 @@
> [...]
> +    exit 1
> +fi
> +
> +NEW_SHA256=$(fetch_darwin "$LATEST_VERSION")
> +
> +sed -i "s/version = \".*\"/version = \"$LATEST_VERSION\"/" "$NIX_DRV"
> +
> +replace_sha "$NEW_SHA256"

No need to reinvent the wheel, you can use common-updater-scripts for the majority of this script:
```patch
diff --git a/pkgs/by-name/it/itsycal/update.sh b/pkgs/by-name/it/itsycal/update.sh
index 551d20303a..cd176cc468 100755
--- a/pkgs/by-name/it/itsycal/update.sh
+++ b/pkgs/by-name/it/itsycal/update.sh
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl gnused nurl xq-xml
+#!nix-shell -i bash -p curl xq-xml common-updater-scripts
 
 set -eu
 
@@ -10,16 +10,6 @@
   exit 1
 fi
 
-fetch_darwin() {
-  VER="$1"
-  URL="https://itsycal.s3.amazonaws.com/Itsycal-${VER}.zip"
-  nurl --hash --expr "(import <nixpkgs> { }).fetchzip { url = \"$URL\"; }"
-}
-
-replace_sha() {
-  sed -i "s|hash = \"sha256-.\{44\}\";|hash = \"$1\";|" "$NIX_DRV"
-}
-
 LATEST_VERSION="$(curl -Ls https://www.mowglii.com/itsycal/versionhistory.html | xq -m -q 'h4' -a 'id' | head -n1)"
 
 if [ -z "$LATEST_VERSION" ]; then
@@ -27,8 +17,4 @@
     exit 1
 fi
 
-NEW_SHA256=$(fetch_darwin "$LATEST_VERSION")
-
-sed -i "s/version = \".*\"/version = \"$LATEST_VERSION\"/" "$NIX_DRV"
-
-replace_sha "$NEW_SHA256"
+update-source-version itsycal "$LATEST_VERSION" --file="$NIX_DRV"
```
