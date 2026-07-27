From: "Adam Thompson-Sharpe" <adamthompsonsharpe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gradle: fix update script with structuredAttrs
Date: Mon, 27 Jul 2026 16:28:25 +0000
Message-ID: <546352.patch.d926b5cacfe1@nixpkgs.nixlore.dev>
In-Reply-To: <546352@nixpkgs.nixlore.dev>
References: <546352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546352/commits/d926b5cacfe11ddd002f76abc512125ab0212792
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1edaf9905e469d102ad3450b8ee0a4a8fe019000)
---
 pkgs/development/tools/build-managers/gradle/update-deps.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/build-managers/gradle/update-deps.nix b/pkgs/development/tools/build-managers/gradle/update-deps.nix
index 814aa888960b..b31a5c755667 100644
--- a/pkgs/development/tools/build-managers/gradle/update-deps.nix
+++ b/pkgs/development/tools/build-managers/gradle/update-deps.nix
@@ -37,6 +37,7 @@ lib.makeOverridable (
     ];
     gradleScript = writeShellScript "gradle-commands.sh" ''
       set -eo pipefail
+      if [ -e "''${NIX_ATTRS_SH_FILE:-}" ]; then . "$NIX_ATTRS_SH_FILE"; fi
       export http_proxy="$MITM_CACHE_ADDRESS"
       export https_proxy="$MITM_CACHE_ADDRESS"
       export SSL_CERT_FILE="$MITM_CACHE_CA"
