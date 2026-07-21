From: "Augustin Trancart" <augustin.trancart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] geoserver: decorrelate geoserver from extension update in update.sh
Date: Tue, 21 Jul 2026 09:27:59 +0000
Message-ID: <544111.patch.1a3cad7fc215@nixpkgs.nixlore.dev>
In-Reply-To: <544111@nixpkgs.nixlore.dev>
References: <544111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544111/commits/1a3cad7fc21520980846eb107f99331de0767226
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, if geoserver package.nix was already updated, the update
script just exited. But in a real execution context, some extensions may
fail (because they don't exist anymore for instance), leaving the
extensions.nix halfway updated. When that happens, we want to edit
extensions.nix to remove those faulty extension and execute `update.sh`
again.

This commit makes this feedback loop less painful, by still iterating on
extensions even if geoserver itself is already updated.

Further improvement could test the extension version before executing
`nix-prefetch-url`, which would speed up the execution.
---
 pkgs/by-name/ge/geoserver/update.sh | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ge/geoserver/update.sh b/pkgs/by-name/ge/geoserver/update.sh
index 133519136043..4516da37a37e 100755
--- a/pkgs/by-name/ge/geoserver/update.sh
+++ b/pkgs/by-name/ge/geoserver/update.sh
@@ -16,12 +16,11 @@ SMALLEST_VERSION=$(printf "%s\n%s" "$UPDATE_NIX_OLD_VERSION" "$UPDATE_NIX_NEW_VE
 
 if [[ "$SMALLEST_VERSION" == "$UPDATE_NIX_NEW_VERSION" ]]; then
   echo "geoserver is up-to-date: $SMALLEST_VERSION"
-  exit 0
+else
+  echo "Updating geoserver..."
+  update-source-version geoserver "$UPDATE_NIX_NEW_VERSION"
 fi
 
-echo "Updating geoserver..."
-update-source-version geoserver "$UPDATE_NIX_NEW_VERSION"
-
 cd "$(dirname "$(readlink -f "$0")")"
 
 mapfile -t EXT_NAMES < <(grep -o -E "hash = .*?; # .*$" ./extensions.nix | sed 's/.* # //' | sort)
