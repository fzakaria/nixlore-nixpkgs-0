From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] meteor: fix update script
Date: Sun, 13 Sep 2026 11:00:33 +0000
Message-ID: <562855.patch.1e73edc38d9d@nixpkgs.nixlore.dev>
In-Reply-To: <562855@nixpkgs.nixlore.dev>
References: <562855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562855/commits/1e73edc38d9d06aa4d50e8364c54620dda0d7e59
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/meteor/update.sh | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/me/meteor/update.sh b/pkgs/by-name/me/meteor/update.sh
index 08e0dfd4f381..393cc48f3d5f 100755
--- a/pkgs/by-name/me/meteor/update.sh
+++ b/pkgs/by-name/me/meteor/update.sh
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p bash common-updater-scripts curl nix-update
+#!nix-shell -i bash -p bash common-updater-scripts curl jq nix-update
 
 releaseInfo=$(curl https://install.meteor.com)
 latestVersion=$(grep <<<"$releaseInfo" -oP 'RELEASE="\K[^"]+')
@@ -13,6 +13,8 @@ if [[ "$latestVersion" == "$currentVersion" ]]; then
    exit 0
 fi
 
+update-source-version meteor $latestVersion
+
 systems=$(nix eval --json -f . meteor.meta.platforms | jq --raw-output '.[]')
 for system in $systems; do
   hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 $(nix-prefetch-url $(nix eval --raw -f . meteor.src.url --system "$system")))
