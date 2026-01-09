From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] radicle-httpd: use canonical release tag
Date: Fri, 09 Jan 2026 10:05:54 +0000
Message-ID: <478349.patch.9a84af4dce84@nixpkgs.nixlore.dev>
In-Reply-To: <478349@nixpkgs.nixlore.dev>
References: <478349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478349/commits/9a84af4dce84cd5a0b15a58d15f2af950f811a84
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c4680ce32479a7b49f12b9ed917a2d69262dc476)
---
 pkgs/by-name/ra/radicle-httpd/package.nix |  3 +--
 pkgs/by-name/ra/radicle-httpd/update.sh   | 17 ++---------------
 2 files changed, 3 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/ra/radicle-httpd/package.nix b/pkgs/by-name/ra/radicle-httpd/package.nix
index 1db4bcd36534..ad75b7928b4b 100644
--- a/pkgs/by-name/ra/radicle-httpd/package.nix
+++ b/pkgs/by-name/ra/radicle-httpd/package.nix
@@ -23,8 +23,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   src = fetchFromRadicle {
     seed = "seed.radicle.xyz";
     repo = "z4V1sjrXqjvFdnCUbxPFqd5p4DtH5";
-    node = "z6MkwPUeUS2fJMfc2HZN1RQTQcTTuhw4HhPySB8JeUg2mVvx";
-    tag = "v${finalAttrs.version}";
+    tag = "releases/${finalAttrs.version}";
     sparseCheckout = [ "radicle-httpd" ];
     hash = "sha256-NA5U+Ac6imbtNabvaeYATfUbbmT48uqWAcbJ+ukJcDs=";
   };
diff --git a/pkgs/by-name/ra/radicle-httpd/update.sh b/pkgs/by-name/ra/radicle-httpd/update.sh
index a4a805f1d7c1..212d9bf7210c 100755
--- a/pkgs/by-name/ra/radicle-httpd/update.sh
+++ b/pkgs/by-name/ra/radicle-httpd/update.sh
@@ -1,19 +1,6 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p coreutils gnused gitMinimal nix-update
+#!nix-shell -i bash -p coreutils gnugrep common-updater-scripts nix-update
 
-set -euo pipefail
-
-dirname="$(dirname "${BASH_SOURCE[0]}")"
-
-url=$(nix-instantiate --eval --raw -A radicle-httpd.src.url)
-old_node=$(nix-instantiate --eval --raw -A radicle-httpd.src.node)
-
-ref=$(git ls-remote "$url" 'refs/namespaces/*/refs/tags/v0*' \
-  | cut -f2 | grep -Ev '\^\{\}$' | sort -t/ -k6rV | head -1)
-[[ "$ref" =~ ^refs/namespaces/([^/]+)/refs/tags/v([^/]+)$ ]]
-new_node="${BASH_REMATCH[1]}"
-version="${BASH_REMATCH[2]}"
-
-sed -i "s/${old_node}/${new_node}/g" "${dirname}/package.nix"
+version=$(list-git-tags | grep -oP '^releases/\K\d+\.\d+\.\d+$' | sort -rV | head -1)
 nix-update --version="$version" radicle-httpd
 nix-update --version=skip radicle-explorer
