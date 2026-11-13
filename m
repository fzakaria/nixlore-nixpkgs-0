From: "Matthew Bauer" <matthew@mercury.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] copilot-language-server: prune other platforms' copilot-sdk packages
Date: Fri, 13 Nov 2026 04:52:54 +0000
Message-ID: <587510.patch.d41732ca4623@nixpkgs.nixlore.dev>
In-Reply-To: <587510@nixpkgs.nixlore.dev>
References: <587510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587510/commits/d41732ca46237ea6d6844c0edbca77bd454231b5
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The per-platform packages under node_modules/@github are now named
copilot-sdk-<platform>-<arch>, which the existing pattern no longer
matches.

This change updates the pattern so the other platforms are not
included. On aarch64-darwin this shrinks the output from 870M to 175M.

Assisted-by: pi (Claude Opus 5.5)
---
 pkgs/by-name/co/copilot-language-server/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/copilot-language-server/package.nix b/pkgs/by-name/co/copilot-language-server/package.nix
index d5861bab95d9..032b27695034 100644
--- a/pkgs/by-name/co/copilot-language-server/package.nix
+++ b/pkgs/by-name/co/copilot-language-server/package.nix
@@ -41,8 +41,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     cp -r ./* $server/
 
     find "$server/node_modules/@github" -mindepth 1 -maxdepth 1 \
-      \( -name 'copilot-linux-*' -o -name 'copilot-darwin-*' -o -name 'copilot-win32-*' \) \
-      ! -name "copilot-${platform}-${arch}" -exec rm -rf {} +
+      \( -name 'copilot-linux-*' -o -name 'copilot-darwin-*' -o -name 'copilot-win32-*' \
+        -o -name 'copilot-sdk-linux-*' -o -name 'copilot-sdk-darwin-*' -o -name 'copilot-sdk-win32-*' \) \
+      ! -name "copilot-${platform}-${arch}" ! -name "copilot-sdk-${platform}-${arch}" \
+      -exec rm -rf {} +
 
     find "$server/bin" "$server/compiled" -mindepth 1 -maxdepth 1 ! -name "${platform}" -exec rm -rf {} +
     find "$server/bin/${platform}" "$server/compiled/${platform}" -mindepth 1 -maxdepth 1 ! -name "${arch}" -exec rm -rf {} +
