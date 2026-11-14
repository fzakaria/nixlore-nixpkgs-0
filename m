From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] copilot-language-server: prune non-target platform SDK packages
Date: Sat, 14 Nov 2026 01:42:41 +0000
Message-ID: <587931.patch.ac392b6d4641@nixpkgs.nixlore.dev>
In-Reply-To: <587931@nixpkgs.nixlore.dev>
References: <587931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587931/commits/ac392b6d46412ade1cf4935d4033d1ad2c2bfad6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/copilot-language-server/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/copilot-language-server/package.nix b/pkgs/by-name/co/copilot-language-server/package.nix
index d5861bab95d9..94e1007b2785 100644
--- a/pkgs/by-name/co/copilot-language-server/package.nix
+++ b/pkgs/by-name/co/copilot-language-server/package.nix
@@ -41,8 +41,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     cp -r ./* $server/
 
     find "$server/node_modules/@github" -mindepth 1 -maxdepth 1 \
-      \( -name 'copilot-linux-*' -o -name 'copilot-darwin-*' -o -name 'copilot-win32-*' \) \
-      ! -name "copilot-${platform}-${arch}" -exec rm -rf {} +
+      -name 'copilot-sdk-*' \
+      ! -name "copilot-sdk-${platform}-${arch}" -exec rm -rf {} +
 
     find "$server/bin" "$server/compiled" -mindepth 1 -maxdepth 1 ! -name "${platform}" -exec rm -rf {} +
     find "$server/bin/${platform}" "$server/compiled/${platform}" -mindepth 1 -maxdepth 1 ! -name "${arch}" -exec rm -rf {} +
