From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/77] tailwindcss_4: drop `x86_64-darwin` from update script
Date: Sun, 12 Jul 2026 19:59:09 +0000
Message-ID: <541166.patch.5ad13232c018@nixpkgs.nixlore.dev>
In-Reply-To: <541166@nixpkgs.nixlore.dev>
References: <541166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541166/commits/5ad13232c01872ea1cedd83a4cfee8d3ae8991c8
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tailwindcss_4/update.sh | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ta/tailwindcss_4/update.sh b/pkgs/by-name/ta/tailwindcss_4/update.sh
index dbb5912c3437..93ea8329299e 100755
--- a/pkgs/by-name/ta/tailwindcss_4/update.sh
+++ b/pkgs/by-name/ta/tailwindcss_4/update.sh
@@ -24,12 +24,10 @@ VER=$(list-git-tags --url=https://github.com/tailwindlabs/tailwindcss | rg 'v4[0
 
 LINUX_X64_HASH=$(fetch_arch "$VER" "linux-x64")
 LINUX_AARCH64_HASH=$(fetch_arch "$VER" "linux-arm64")
-DARWIN_X64_HASH=$(fetch_arch "$VER" "macos-x64")
 DARWIN_AARCH64_HASH=$(fetch_arch "$VER" "macos-arm64")
 
 sed -i "s/version = \".*\"/version = \"$VER\"/" "$NIX_DRV"
 
 replace_hash "x86_64-linux" "$LINUX_X64_HASH"
 replace_hash "aarch64-linux" "$LINUX_AARCH64_HASH"
-replace_hash "x86_64-darwin" "$DARWIN_X64_HASH"
 replace_hash "aarch64-darwin" "$DARWIN_AARCH64_HASH"
