From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 49/77] phoenixd: drop `x86_64-darwin` from update script
Date: Sun, 12 Jul 2026 19:59:32 +0000
Message-ID: <541166.patch.792d6a0fbf5d@nixpkgs.nixlore.dev>
In-Reply-To: <541166@nixpkgs.nixlore.dev>
References: <541166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541166/commits/792d6a0fbf5de59d77f2974f1e4f95f311c49814
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/phoenixd/update.sh | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ph/phoenixd/update.sh b/pkgs/by-name/ph/phoenixd/update.sh
index a983312c6a71..4c051abfede3 100755
--- a/pkgs/by-name/ph/phoenixd/update.sh
+++ b/pkgs/by-name/ph/phoenixd/update.sh
@@ -17,7 +17,6 @@ fi
 
 for system in \
     aarch64-linux \
-    x86_64-darwin \
     aarch64-darwin; do
     hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 $(nix-prefetch-url $(nix-instantiate --eval -E "with import ./. {}; phoenixd.src.url" --system "$system" | tr -d '"')))
     update-source-version phoenixd $latestVersion $hash --system=$system --ignore-same-version
