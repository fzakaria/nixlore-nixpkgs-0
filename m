From: "Adam Thompson-Sharpe" <adamthompsonsharpe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gradle: fix update script with structuredAttrs
Date: Thu, 18 Jun 2026 13:11:04 +0000
Message-ID: <532975.patch.1edaf9905e46@nixpkgs.nixlore.dev>
In-Reply-To: <532975@nixpkgs.nixlore.dev>
References: <532975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532975/commits/1edaf9905e469d102ad3450b8ee0a4a8fe019000
X-GitHub-Login: MysteryBlokHed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
