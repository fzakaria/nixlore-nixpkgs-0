From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 69/77] lens: drop `x86_64-darwin` from update script
Date: Sun, 12 Jul 2026 19:59:52 +0000
Message-ID: <541166.patch.3eea541e4d9b@nixpkgs.nixlore.dev>
In-Reply-To: <541166@nixpkgs.nixlore.dev>
References: <541166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541166/commits/3eea541e4d9b2a4c842db5236d4881a3b920f54a
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/lens/update.sh | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/le/lens/update.sh b/pkgs/by-name/le/lens/update.sh
index 12174d9799fc..ec0f3bd9d32f 100755
--- a/pkgs/by-name/le/lens/update.sh
+++ b/pkgs/by-name/le/lens/update.sh
@@ -28,10 +28,9 @@ appimage_hash=$(manifest_hash '.x86_64.AppImage' "$linux_manifest")
 dmg_hash=$(manifest_hash '-latest.dmg' "$mac_manifest")
 arm64_dmg_hash=$(manifest_hash '-arm64.dmg' "$mac_manifest")
 
-# The three platforms share one version but have distinct hashes. --system picks
+# The two platforms share one version but have distinct hashes. --system picks
 # which source (and therefore which hash) update-source-version rewrites; passing
 # the hash explicitly avoids a download. The version is written on the first call,
 # so the darwin calls need --ignore-same-version to not early-exit as "unchanged".
 update-source-version lens "$version" "$appimage_hash" --system=x86_64-linux
-update-source-version lens "$version" "$dmg_hash" --system=x86_64-darwin --ignore-same-version
 update-source-version lens "$version" "$arm64_dmg_hash" --system=aarch64-darwin --ignore-same-version
