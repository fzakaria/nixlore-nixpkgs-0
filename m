From: "Nikita Denissov" <n.denissov@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yandex-music: 5.127.0 -> 5.128.0
Date: Sun, 22 Nov 2026 15:51:02 +0000
Message-ID: <591770.patch.21dfd5dfd29a@nixpkgs.nixlore.dev>
In-Reply-To: <591770@nixpkgs.nixlore.dev>
References: <591770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591770/commits/21dfd5dfd29a0576f131d31752bd2acca798405f
X-GitHub-Login: ndenissov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yandex-music/package.nix | 11 +++++++----
 pkgs/by-name/ya/yandex-music/update.sh   |  8 +++++++-
 2 files changed, 14 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ya/yandex-music/package.nix b/pkgs/by-name/ya/yandex-music/package.nix
index fd2546130271..249ce99b2e5c 100644
--- a/pkgs/by-name/ya/yandex-music/package.nix
+++ b/pkgs/by-name/ya/yandex-music/package.nix
@@ -10,16 +10,16 @@
   _7zz,
 }:
 let
-  version = "5.127.0";
+  version = "5.128.0";
 
   linuxSrc = fetchurl {
     url = "https://desktop.app.music.yandex.net/stable/Yandex_Music_amd64_${version}.deb";
-    hash = "sha256-Xn/B6hjE+ijGSf453yw6av+tTRvwBQFDgVaazCOOVXs=";
+    hash = "sha256-NvNajTsw0sxy83ingAq3Cr34rzcVDpaSAJ+Ol9kyI+k=";
   };
 
   darwinSrc = fetchurl {
     url = "https://desktop.app.music.yandex.net/stable/Yandex_Music_universal_${version}.dmg";
-    hash = "sha256-v/jCKcsY6LXVAxyoBfRZji6w/FmZlQR2jl1MWz8It88=";
+    hash = "sha256-6LLtnh2SHfA1HmQZjeeTupqWcGdoE3hZ9C/uduJeqEw=";
   };
 in
 stdenvNoCC.mkDerivation {
@@ -114,7 +114,10 @@ stdenvNoCC.mkDerivation {
     homepage = "https://music.yandex.com/";
     downloadPage = "https://music.yandex.com/download/";
     license = lib.licenses.unfree;
-    maintainers = with lib.maintainers; [ shved ];
+    maintainers = with lib.maintainers; [
+      shved
+      ndenissov
+    ];
     # Do not inherit electron.meta.platforms:
     # - Linux: source is amd64 deb; pure JS app.asar runs on x86_64/aarch64 host electron.
     #   Remaining electron platforms (32-bit, riscv, mips, etc.) are unsupported.
diff --git a/pkgs/by-name/ya/yandex-music/update.sh b/pkgs/by-name/ya/yandex-music/update.sh
index b3fe22d6528f..1a8d5e555528 100755
--- a/pkgs/by-name/ya/yandex-music/update.sh
+++ b/pkgs/by-name/ya/yandex-music/update.sh
@@ -8,4 +8,10 @@ version="$(
     sed -n 's/^version: \(.*\)$/\1/p'
 )"
 
-update-source-version yandex-music "$version"
+update-source-version yandex-music "$version" --system=x86_64-linux
+
+darwin_url="https://desktop.app.music.yandex.net/stable/Yandex_Music_universal_${version}.dmg"
+darwin_hash="$(nix hash convert --hash-algo sha256 --to sri "$(nix-prefetch-url --type sha256 "$darwin_url")")"
+
+sed -i "/darwinSrc = fetchurl {/,/};/ s|hash = \".*\";|hash = \"${darwin_hash}\";|" \
+  pkgs/by-name/ya/yandex-music/package.nix
