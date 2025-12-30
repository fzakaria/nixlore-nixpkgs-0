From: "Max Koon" <22125083+k2on@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protonmail-desktop: add aarch64-linux support
Date: Tue, 30 Dec 2025 00:05:11 +0000
Message-ID: <475180.patch.ea5a91b5f953@nixpkgs.nixlore.dev>
In-Reply-To: <475180@nixpkgs.nixlore.dev>
References: <475180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475180/commits/ea5a91b5f9535072cc54d971151e071d41e8a98b
X-GitHub-Login: k2on
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/protonmail-desktop/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/pr/protonmail-desktop/package.nix b/pkgs/by-name/pr/protonmail-desktop/package.nix
index dc5b58f3ee8d..e9b32b974ec9 100644
--- a/pkgs/by-name/pr/protonmail-desktop/package.nix
+++ b/pkgs/by-name/pr/protonmail-desktop/package.nix
@@ -24,6 +24,10 @@ stdenv.mkDerivation {
         url = "https://proton.me/download/mail/linux/${version}/ProtonMail-desktop-beta.deb";
         hash = linuxHash;
       };
+      "aarch64-linux" = fetchurl {
+        url = "https://proton.me/download/mail/linux/${version}/ProtonMail-desktop-beta.deb";
+        hash = linuxHash;
+      };
       "aarch64-darwin" = fetchurl {
         url = "https://proton.me/download/mail/macos/${version}/ProtonMail-desktop.dmg";
         hash = darwinHash;
@@ -96,6 +100,7 @@ stdenv.mkDerivation {
     ];
     platforms = [
       "x86_64-linux"
+      "aarch64-linux"
     ]
     ++ lib.platforms.darwin;
     sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
