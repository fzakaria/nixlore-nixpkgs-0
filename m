From: "Alex Decious" <alex.decious@shopify.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/make-disk-image: disable auto-optimise-store
Date: Mon, 06 Jul 2026 19:22:33 +0000
Message-ID: <539048.patch.757cea3cd55b@nixpkgs.nixlore.dev>
In-Reply-To: <539048@nixpkgs.nixlore.dev>
References: <539048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539048/commits/757cea3cd55b1af397fd5800650fda77403aeab0
X-GitHub-Login: adeci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/make-disk-image.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/lib/make-disk-image.nix b/nixos/lib/make-disk-image.nix
index f9785333a7a8..fdc2f8bef33a 100644
--- a/nixos/lib/make-disk-image.nix
+++ b/nixos/lib/make-disk-image.nix
@@ -514,6 +514,13 @@ let
     export NIX_STATE_DIR=$TMPDIR/state
     nix-store --load-db < ${closureInfo}/registration
 
+    # Force auto-optimise-store off for every store write into $root below.
+    # cptofs (LKL) does not preserve hard links, so populated .links entries
+    # would be copied as independent files and can significantly inflate the
+    # image. Nix can regenerate the optimisation cache on demand via
+    # `nix-store --optimise`.
+    export NIX_CONFIG="auto-optimise-store = false"
+
     chmod 755 "$TMPDIR"
     echo "running nixos-install..."
     nixos-install --root $root --no-bootloader --no-root-passwd \
