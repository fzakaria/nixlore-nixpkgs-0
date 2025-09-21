From: "kirpy0x" <kkrrp1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gossip: add copyDesktopItems mimeTypes
Date: Sun, 21 Sep 2025 21:23:50 +0000
Message-ID: <445073.patch.1b1d5805ddff@nixpkgs.nixlore.dev>
In-Reply-To: <445073@nixpkgs.nixlore.dev>
References: <445073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445073/commits/1b1d5805ddffbb4a595de2bbb831c3cd40b04039
X-GitHub-Login: kirpy0x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gossip/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/go/gossip/package.nix b/pkgs/by-name/go/gossip/package.nix
index be2ad199f1f4..4821daaab8e8 100644
--- a/pkgs/by-name/go/gossip/package.nix
+++ b/pkgs/by-name/go/gossip/package.nix
@@ -9,6 +9,7 @@
   libGL,
   libxkbcommon,
   makeDesktopItem,
+  copyDesktopItems,
   openssl,
   pkg-config,
   rustPlatform,
@@ -50,6 +51,7 @@ rustPlatform.buildRustPackage rec {
     git
     pkg-config
     rustPlatform.bindgenHook
+    copyDesktopItems
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     wayland-scanner
@@ -110,6 +112,7 @@ rustPlatform.buildRustPackage rec {
         "InstantMessaging"
       ];
       startupWMClass = "gossip";
+      mimeTypes = [ "x-scheme-handler/nostr" ];
     })
   ];
 
