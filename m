From: "Jon Kyl" <jonathan5kyl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] make-disk-image: only chmod TMPDIR if permissions are insufficient
Date: Tue, 20 Jan 2026 02:56:19 +0000
Message-ID: <481840.patch.59cbcc2ed58c@nixpkgs.nixlore.dev>
In-Reply-To: <481840@nixpkgs.nixlore.dev>
References: <481840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481840/commits/59cbcc2ed58cd7fc67885546c59dc21e552766f5
X-GitHub-Login: jkyl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The unconditional `chmod 755 "$TMPDIR"` fails in build environments
where TMPDIR is not owned by the build user, even when permissions
are already sufficient (e.g., 777).

This occurs in Determinate Nix's native linux builder on macOS, where
/build is owned by root but builds run as nixbld. Since only a file's
owner can chmod it, the build fails despite 777 permissions already
satisfying the o+rx requirement that nixos-install checks for.

Fix by checking if permissions already satisfy o+rx (mode ending in 5+)
before attempting chmod. This matches the logic in nixos-install.sh
that was added in PR #90431.
---
 nixos/lib/make-disk-image.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/lib/make-disk-image.nix b/nixos/lib/make-disk-image.nix
index f9785333a7a8..88b810e90806 100644
--- a/nixos/lib/make-disk-image.nix
+++ b/nixos/lib/make-disk-image.nix
@@ -514,7 +514,13 @@ let
     export NIX_STATE_DIR=$TMPDIR/state
     nix-store --load-db < ${closureInfo}/registration
 
-    chmod 755 "$TMPDIR"
+    # Ensure TMPDIR has o+rx for nixos-install's permission check.
+    # Only chmod if needed; skip if we don't own the directory (e.g., in some
+    # sandboxed builders where TMPDIR is pre-created by root with 777 perms).
+    tmpdir_mode=$(stat -c '%a' "$TMPDIR")
+    if [[ "''${tmpdir_mode: -1}" -lt 5 ]]; then
+      chmod 755 "$TMPDIR"
+    fi
     echo "running nixos-install..."
     nixos-install --root $root --no-bootloader --no-root-passwd \
       --system ${config.system.build.toplevel} \
