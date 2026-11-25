From: "Alexandru Nechita" <alexandru.italia32@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] tidal-hifi: update updateScript for multi-platform castlabs-electron
Date: Wed, 25 Nov 2026 11:37:31 +0000
Message-ID: <593010.patch.cb2b7bc82f86@nixpkgs.nixlore.dev>
In-Reply-To: <593010@nixpkgs.nixlore.dev>
References: <593010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593010/commits/cb2b7bc82f86e67e7c0f329752cfee96ee3f87cb
X-GitHub-Login: alexandru0-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tidal-hifi/package.nix | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ti/tidal-hifi/package.nix b/pkgs/by-name/ti/tidal-hifi/package.nix
index 112436ca2604..14ee26ca61f0 100644
--- a/pkgs/by-name/ti/tidal-hifi/package.nix
+++ b/pkgs/by-name/ti/tidal-hifi/package.nix
@@ -209,13 +209,22 @@ buildNpmPackage (finalAttrs: {
           common-updater-scripts
         ]
       }:$PATH"
+      export NIXPKGS_ALLOW_UNFREE=1
 
       nix-update 'tidal-hifi'
 
       TIDAL_VERSION="$(nix-instantiate --eval --raw -A 'tidal-hifi.version')"
-      NEW_VERSION="$(curl --silent "https://raw.githubusercontent.com/Mastermindzh/tidal-hifi/refs/tags/$TIDAL_VERSION/build/electron-builder.base.yml" | yq -r '.electronVersion')"
-
-      NIXPKGS_ALLOW_UNFREE=1 update-source-version tidal-hifi.castlabs-electron "$NEW_VERSION"
+      OLD_ELECTRON_VERSION="$(nix-instantiate --eval --raw -A 'tidal-hifi.castlabs-electron.version')"
+      NEW_ELECTRON_VERSION="$(curl --silent --fail "https://raw.githubusercontent.com/Mastermindzh/tidal-hifi/refs/tags/$TIDAL_VERSION/build/electron-builder.base.yml" | yq -r '.electronVersion')"
+
+      if [[ "$NEW_ELECTRON_VERSION" != "$OLD_ELECTRON_VERSION" ]]; then
+        for system in ${lib.concatStringsSep " " (builtins.attrNames castlabs-electron.sources)}; do
+          update-source-version \
+            tidal-hifi.castlabs-electron "$NEW_ELECTRON_VERSION" \
+            --source-key="sources.$system" \
+            --ignore-same-version
+        done
+      fi
     '';
   };
 
