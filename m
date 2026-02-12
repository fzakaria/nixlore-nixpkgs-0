From: "Bruno Rodrigues" <bruno@brodrigues.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] positron-bin: fix update script
Date: Thu, 12 Feb 2026 10:44:28 +0000
Message-ID: <489757.patch.18f1bc5ce0b7@nixpkgs.nixlore.dev>
In-Reply-To: <489757@nixpkgs.nixlore.dev>
References: <489757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489757/commits/18f1bc5ce0b7c22c4ffeb58d5e506c8c251b0e7a
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/positron-bin/update.sh | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/positron-bin/update.sh b/pkgs/by-name/po/positron-bin/update.sh
index 6424263fa45b..aa048f836f6f 100755
--- a/pkgs/by-name/po/positron-bin/update.sh
+++ b/pkgs/by-name/po/positron-bin/update.sh
@@ -18,11 +18,11 @@ fi
 
 # Update Darwin hash.
 current_hash=$(nix store prefetch-file --json --hash-type sha256 \
-    "https://cdn.posit.co/positron/releases/mac/universal/Positron-${current_version}-universal.dmg" \
+    "https://cdn.posit.co/positron/releases/mac/arm64/Positron-${current_version}-arm64.dmg" \
     | jq -r .hash)
 
 new_hash=$(nix store prefetch-file --json --hash-type sha256 \
-    "https://cdn.posit.co/positron/releases/mac/universal/Positron-${new_version}-universal.dmg" \
+    "https://cdn.posit.co/positron/releases/mac/arm64/Positron-${new_version}-arm64.dmg" \
     | jq -r .hash)
 
 sed -i "s|$current_hash|$new_hash|g" $positron_nix
