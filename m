From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/77] urbit: drop `x86_64-darwin` from update script
Date: Sun, 12 Jul 2026 19:59:03 +0000
Message-ID: <541166.patch.fba6a76e376e@nixpkgs.nixlore.dev>
In-Reply-To: <541166@nixpkgs.nixlore.dev>
References: <541166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541166/commits/fba6a76e376ea77388e83acb53b9ccfdc06549d7
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ur/urbit/update-bin.sh | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ur/urbit/update-bin.sh b/pkgs/by-name/ur/urbit/update-bin.sh
index d8cc7deb9bb8..f26c53dc49f6 100755
--- a/pkgs/by-name/ur/urbit/update-bin.sh
+++ b/pkgs/by-name/ur/urbit/update-bin.sh
@@ -19,7 +19,6 @@ prefetch() {
 LINUX_AARCH64_SHA256=$(prefetch "linux-aarch64")
 LINUX_X64_SHA256=$(prefetch "linux-x86_64")
 DARWIN_AARCH64_SHA256=$(prefetch "macos-aarch64")
-DARWIN_X64_SHA256=$(prefetch "macos-x86_64")
 
 sed -i "s/version = \".*\"/version = \"$VERSION\"/" "$NIX_DRV"
 
@@ -32,4 +31,3 @@ replace-sha256() {
 replace-sha256 "aarch64-linux" "$LINUX_AARCH64_SHA256"
 replace-sha256 "x86_64-linux" "$LINUX_X64_SHA256"
 replace-sha256 "aarch64-darwin" "$DARWIN_AARCH64_SHA256"
-replace-sha256 "x86_64-darwin" "$DARWIN_X64_SHA256"
