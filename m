From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/77] codeium: drop `x86_64-darwin` from update script
Date: Sun, 12 Jul 2026 19:59:21 +0000
Message-ID: <541166.patch.f9e8c0b41f72@nixpkgs.nixlore.dev>
In-Reply-To: <541166@nixpkgs.nixlore.dev>
References: <541166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541166/commits/f9e8c0b41f722464d42feb2d437c03e8283633cf
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codeium/update.sh | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/co/codeium/update.sh b/pkgs/by-name/co/codeium/update.sh
index 268886b576a0..1c3bfabb32dd 100755
--- a/pkgs/by-name/co/codeium/update.sh
+++ b/pkgs/by-name/co/codeium/update.sh
@@ -24,12 +24,10 @@ CODEIUM_VER=$(curl -s "https://api.github.com/repos/Exafunction/codeium/releases
 
 CODEIUM_LINUX_X64_HASH=$(fetch_arch "$CODEIUM_VER" "linux_x64")
 CODEIUM_LINUX_AARCH64_HASH=$(fetch_arch "$CODEIUM_VER" "linux_arm")
-CODEIUM_DARWIN_X64_HASH=$(fetch_arch "$CODEIUM_VER" "macos_x64")
 CODEIUM_DARWIN_AARCH64_HASH=$(fetch_arch "$CODEIUM_VER" "macos_arm")
 
 sed -i "s/version = \".*\"/version = \"$CODEIUM_VER\"/" "$NIX_DRV"
 
 replace_hash "x86_64-linux" "$CODEIUM_LINUX_X64_HASH"
 replace_hash "aarch64-linux" "$CODEIUM_LINUX_AARCH64_HASH"
-replace_hash "x86_64-darwin" "$CODEIUM_DARWIN_X64_HASH"
 replace_hash "aarch64-darwin" "$CODEIUM_DARWIN_AARCH64_HASH"
