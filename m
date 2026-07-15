From: "Fida Waseque Choudhury" <146055002+u3kkasha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] antigravity-cli: remove x86_64-darwin from update.sh system list
Date: Wed, 15 Jul 2026 08:35:21 +0000
Message-ID: <542156.patch.fee5081dc86c@nixpkgs.nixlore.dev>
In-Reply-To: <542156@nixpkgs.nixlore.dev>
References: <542156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542156/commits/fee5081dc86c00adee3b5cb2c063735af871cba3
X-GitHub-Login: u3kkasha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed x86_64-darwin from the system list in update.sh as it was removed from package.nix in commit fdb8206.
---
 pkgs/by-name/an/antigravity-cli/update.sh | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/an/antigravity-cli/update.sh b/pkgs/by-name/an/antigravity-cli/update.sh
index 835800502981..61ca43ac4483 100755
--- a/pkgs/by-name/an/antigravity-cli/update.sh
+++ b/pkgs/by-name/an/antigravity-cli/update.sh
@@ -25,7 +25,6 @@ update-source-version --version-key=version antigravity-cli $latestVersion || tr
 for system in \
     x86_64-linux \
     aarch64-linux \
-    x86_64-darwin \
     aarch64-darwin; do
     hash=$(nix store prefetch-file --json --hash-type sha256 \
       $(nix-instantiate --eval --raw -E "with import ./. {}; antigravity-cli.src.url" --system "$system") | jq -r '.hash')
