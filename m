From: "Thibaut Smith" <thibaut.smith@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] fluxcd: fix update script
Date: Fri, 30 Oct 2026 18:43:58 +0000
Message-ID: <581077.patch.563d805a0568@nixpkgs.nixlore.dev>
In-Reply-To: <581077@nixpkgs.nixlore.dev>
References: <581077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581077/commits/563d805a0568eef798452d96094efe3d0b8ed19b
X-GitHub-Login: Videl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fluxcd/update.sh | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fl/fluxcd/update.sh b/pkgs/by-name/fl/fluxcd/update.sh
index ba78035dc29d..641addedd533 100755
--- a/pkgs/by-name/fl/fluxcd/update.sh
+++ b/pkgs/by-name/fl/fluxcd/update.sh
@@ -5,10 +5,13 @@ set -eu -o pipefail
 set -x
 
 # Compute the relative dir of the update script
-SCRIPT_DIR="$(cd -- "$(dirname "$0")" >/dev/null 2>&1; pwd -P)"
+SCRIPT_DIR="$(
+  cd -- "$(dirname "$0")" >/dev/null 2>&1
+  pwd -P
+)"
 
 # Update version, src hash, and vendor hash
-nix-update fluxcd
+nix-update fluxcd -f "$SCRIPT_DIR/../../../.."
 
 # Read the potentially updated version from `nix-update fluxcd` using SCRIPT_DIR
 VERSION=$(sed -n 's/.*version = "\(.*\)".*/\1/p' "${SCRIPT_DIR}/package.nix" | head -1)
