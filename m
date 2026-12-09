From: "Gabe Venberg" <gabevenberg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] janetPackages: fix runtime dependency propagation and strictDeps
Date: Wed, 09 Dec 2026 23:33:38 +0000
Message-ID: <600092.patch.fb7aaa125ab7@nixpkgs.nixlore.dev>
In-Reply-To: <600092@nixpkgs.nixlore.dev>
References: <600092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600092/commits/fb7aaa125ab788f81901c6f3460d3333afcefaf4
X-GitHub-Login: gabevenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/janet-modules/bundle.nix     |  7 +++++--
 pkgs/development/janet-modules/default.nix    |  9 +++++++--
 .../hooks/bundle-install-hook.sh              | 19 ++++++++++++++++++-
 3 files changed, 30 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/janet-modules/bundle.nix b/pkgs/development/janet-modules/bundle.nix
index f1bc60ac6a5c..f916ef9ac66c 100644
--- a/pkgs/development/janet-modules/bundle.nix
+++ b/pkgs/development/janet-modules/bundle.nix
@@ -13,7 +13,7 @@ lib.extendMkDerivation {
   ];
 
   extendDrvArgs =
-    finalAttrs:
+    _finalAttrs:
     {
       shimJPM ? false,
       bundleName ? attrs.pname,
@@ -25,7 +25,10 @@ lib.extendMkDerivation {
       buildInputs = buildInputs ++ [ janet ];
       nativeBuildInputs =
         nativeBuildInputs
-        ++ [ janetHooks.bundleInstallHook ]
+        ++ [
+          janet
+          janetHooks.bundleInstallHook
+        ]
         ++ lib.optionals shimJPM [ janetHooks.bundleShimJpmHook ];
 
       doInstallCheck = true;
diff --git a/pkgs/development/janet-modules/default.nix b/pkgs/development/janet-modules/default.nix
index bfc94384ca62..90c2d65b053c 100644
--- a/pkgs/development/janet-modules/default.nix
+++ b/pkgs/development/janet-modules/default.nix
@@ -14,7 +14,7 @@ lib.makeScope newScope (
       packagesFn:
       let
         janet = self.janet;
-        packages = lib.toList (packagesFn self);
+        packages = packagesFn self;
         paths = map (p: "${p}/lib/janet") packages ++ [ "${janet}/lib/janet" ];
         janetPath = lib.concatStringsSep ":" paths;
       in
@@ -36,7 +36,12 @@ lib.makeScope newScope (
           for pkg in ${lib.escapeShellArgs packages}; do
             for bin in "$pkg/lib/janet/bin/"*; do
               [ -e "$bin" ] || continue
-              makeWrapper "$bin" "$out/bin/$(basename "$bin")" \
+              destination="$out/bin/$(basename "$bin")"
+              if [[ -e "$destination" || -L "$destination" ]]; then
+                echo "Conflicting Janet executable: $bin and $destination" >&2
+                exit 1
+              fi
+              makeWrapper "$bin" "$destination" \
                 --prefix JANET_PATH : "${janetPath}"
             done
           done
diff --git a/pkgs/development/janet-modules/hooks/bundle-install-hook.sh b/pkgs/development/janet-modules/hooks/bundle-install-hook.sh
index 093f1ead2a6a..bfeec452983e 100644
--- a/pkgs/development/janet-modules/hooks/bundle-install-hook.sh
+++ b/pkgs/development/janet-modules/hooks/bundle-install-hook.sh
@@ -11,7 +11,24 @@ janetBundleInstallHook() {
   # $target to become the new syspath for this install.
   export JANET_PATH="${JANET_PATH:+$JANET_PATH:}$target"
 
-  mkdir -p "$target"
+  mkdir -p "$target/bundle"
+  local -a dependencies=()
+  concatTo dependencies propagatedBuildInputs
+  local path bundle destination
+  for path in "${dependencies[@]}"; do
+    for bundle in "$path/lib/janet/bundle/"*; do
+      [[ -d "$bundle" && -r "$bundle/manifest.jdn" ]] || continue
+      destination="$target/bundle/$(basename "$bundle")"
+      if [[ -e "$destination" || -L "$destination" ]]; then
+        if [[ ! "$destination" -ef "$bundle" ]]; then
+          echo "Conflicting Janet bundle: $bundle and $destination" >&2
+          return 1
+        fi
+      else
+        ln -s "$(readlink -f "$bundle")" "$destination"
+      fi
+    done
+  done
   janet --install .
 
   if [ -d "$target/bin" ]; then
