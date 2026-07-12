From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/77] mochi: drop `x86_64-darwin` from update script
Date: Sun, 12 Jul 2026 19:59:13 +0000
Message-ID: <541166.patch.c93b651c03e7@nixpkgs.nixlore.dev>
In-Reply-To: <541166@nixpkgs.nixlore.dev>
References: <541166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541166/commits/c93b651c03e7276414bb884f20fb5e35158bac4d
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mochi/package.nix |  8 ++------
 pkgs/by-name/mo/mochi/update.sh   | 12 +++++-------
 2 files changed, 7 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/mo/mochi/package.nix b/pkgs/by-name/mo/mochi/package.nix
index 81d56f9eb8ae..c513e7211733 100644
--- a/pkgs/by-name/mo/mochi/package.nix
+++ b/pkgs/by-name/mo/mochi/package.nix
@@ -41,12 +41,8 @@ let
     inherit pname version meta;
 
     src = fetchurl {
-      url = "https://download.mochi.cards/releases/Mochi-${version}${lib.optionalString stdenv.hostPlatform.isAarch64 "-arm64"}.dmg";
-      hash =
-        if stdenv.hostPlatform.isAarch64 then
-          "sha256-2NADaVzkibWjxBymeF1McGEQH6xHaqDMBg080kCI0F8="
-        else
-          "sha256-XM4vQVQ9QtvqyDu2Wx/8/Z+8H2DetfCufJYrX/1JHFw=";
+      url = "https://download.mochi.cards/releases/Mochi-${version}-arm64.dmg";
+      hash = "sha256-2NADaVzkibWjxBymeF1McGEQH6xHaqDMBg080kCI0F8=";
     };
 
     sourceRoot = ".";
diff --git a/pkgs/by-name/mo/mochi/update.sh b/pkgs/by-name/mo/mochi/update.sh
index cc6e20044d54..64c69ee0f4a9 100755
--- a/pkgs/by-name/mo/mochi/update.sh
+++ b/pkgs/by-name/mo/mochi/update.sh
@@ -17,10 +17,8 @@ fi
 # Update version and hash for x86_64-linux (AppImage)
 update-source-version mochi "$latestVersion" --system=x86_64-linux
 
-# Update hashes for darwin systems
-for system in x86_64-darwin aarch64-darwin; do
-    url=$(nix-instantiate --eval --json -E "with import ./. { system = \"$system\"; }; mochi.src.url" | tr -d '"')
-    hash=$(nix-prefetch-url "$url")
-    sriHash=$(nix --extra-experimental-features nix-command hash convert --hash-algo sha256 --to sri "$hash")
-    update-source-version mochi "$latestVersion" "$sriHash" --system="$system" --ignore-same-version
-done
+# Update hash for aarch64-darwin
+url=$(nix-instantiate --eval --json -E "with import ./. { system = \"aarch64-darwin\"; }; mochi.src.url" | tr -d '"')
+hash=$(nix-prefetch-url "$url")
+sriHash=$(nix --extra-experimental-features nix-command hash convert --hash-algo sha256 --to sri "$hash")
+update-source-version mochi "$latestVersion" "$sriHash" --system=aarch64-darwin  --ignore-same-version
