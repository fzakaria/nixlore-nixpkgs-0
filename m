From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] signal-desktop-bin: fix update script
Date: Thu, 12 Feb 2026 17:02:00 +0000
Message-ID: <489849.patch.306277df9747@nixpkgs.nixlore.dev>
In-Reply-To: <489849@nixpkgs.nixlore.dev>
References: <489849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489849/commits/306277df974716c7727cc73ae1b5968a62f51ce4
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/signal-desktop-bin/update.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/si/signal-desktop-bin/update.sh b/pkgs/by-name/si/signal-desktop-bin/update.sh
index 408624617ada..7d3696642b58 100755
--- a/pkgs/by-name/si/signal-desktop-bin/update.sh
+++ b/pkgs/by-name/si/signal-desktop-bin/update.sh
@@ -17,7 +17,7 @@ latestBuildAarch64=$(jq '.id' <<< $latestBuildInfoAarch64)
 latestVersionAarch64=$(jq -r '.source_package.version' <<< $latestBuildInfoAarch64)
 latestPrettyVersionAarch64="${latestVersionAarch64%-*}"
 
-darwinHash="$(nix --extra-experimental-features nix-command hash convert --hash-algo sha256 --to sri "$(nix-prefetch-url "https://updates.signal.org/desktop/signal-desktop-mac-universal-${latestVersion}.dmg")")"
+darwinHash="$(nix --extra-experimental-features nix-command hash to-sri --type sha256 "$(nix-prefetch-url "https://updates.signal.org/desktop/signal-desktop-mac-universal-${latestVersion}.dmg")")"
 
 echo "Updating signal-desktop for x86_64-linux"
 update-source-version signal-desktop-bin "$latestVersion" \
