From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 66/77] saw-tools: drop `x86_64-darwin` from update script
Date: Sun, 12 Jul 2026 19:59:49 +0000
Message-ID: <541166.patch.844528779d89@nixpkgs.nixlore.dev>
In-Reply-To: <541166@nixpkgs.nixlore.dev>
References: <541166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541166/commits/844528779d894ff5c872ace0ce6fe263e8caa31c
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/saw-tools/update.sh | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/by-name/sa/saw-tools/update.sh b/pkgs/by-name/sa/saw-tools/update.sh
index 0baf5021543f..2d64cbbac007 100755
--- a/pkgs/by-name/sa/saw-tools/update.sh
+++ b/pkgs/by-name/sa/saw-tools/update.sh
@@ -8,15 +8,12 @@ cd "$(readlink -e "$(dirname "${BASH_SOURCE[0]}")")"
 version="1.5"
 
 aarch64_darwin_url="https://github.com/GaloisInc/saw-script/releases/download/v${version}/saw-${version}-macos-15-ARM64-with-solvers.tar.gz"
-x86_64_darwin_url="https://github.com/GaloisInc/saw-script/releases/download/v${version}/saw-${version}-macos-15-intel-X64-with-solvers.tar.gz"
 x86_64_linux_url="https://github.com/GaloisInc/saw-script/releases/download/v${version}/saw-${version}-ubuntu-22.04-X64-with-solvers.tar.gz"
 
 aarch64_darwin_hash=$(nix-prefetch-url "$aarch64_darwin_url")
-x86_64_darwin_hash=$(nix-prefetch-url "$x86_64_darwin_url")
 x86_64_linux_hash=$(nix-prefetch-url "$x86_64_linux_url")
 
 aarch64_darwin_hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 "$aarch64_darwin_hash")
-x86_64_darwin_hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 "$x86_64_darwin_hash")
 x86_64_linux_hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 "$x86_64_linux_hash")
 
 sed -i "s/version = \".*\"/version = \"${version}\"/" package.nix
@@ -29,10 +26,6 @@ cat >sources.nix <<EOF
     url = "$aarch64_darwin_url";
     hash = "$aarch64_darwin_hash";
   };
-  x86_64-darwin = {
-    url = "$x86_64_darwin_url";
-    hash = "$x86_64_darwin_hash";
-  };
   x86_64-linux = {
     url = "$x86_64_linux_url";
     hash = "$x86_64_linux_hash";
