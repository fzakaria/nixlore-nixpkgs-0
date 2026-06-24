From: "r4v3n6101" <raven6107@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] telegram-desktop: fix missing build dependency
Date: Wed, 24 Jun 2026 00:14:31 +0000
Message-ID: <534779.patch.9a1af43091f8@nixpkgs.nixlore.dev>
In-Reply-To: <534779@nixpkgs.nixlore.dev>
References: <534779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534779/commits/9a1af43091f8f8c0af380e0dd9880455b83294ca
X-GitHub-Login: r4v3n6101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/telegram/kotatogram-desktop/default.nix  | 1 +
 .../instant-messengers/telegram/telegram-desktop/unwrapped.nix  | 2 ++
 2 files changed, 3 insertions(+)

diff --git a/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix
index 0bc68cd19b3c..da4652dca501 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix
@@ -20,6 +20,7 @@ let
     unwrapped = libsForQt5.callPackage ../telegram-desktop/unwrapped.nix {
       inherit stdenv;
       kcoreaddons = null;
+      qtshadertools = null;
     };
   };
   version = "1.4.9";
diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
index 54e6230ecbe7..7472cc1155db 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
@@ -8,6 +8,7 @@
   ninja,
   clang,
   python3,
+  qtshadertools,
   tdlib,
   tg_owt ? callPackage ./tg_owt.nix { inherit stdenv; },
   qtbase,
@@ -60,6 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
     ninja
     python3
+    qtshadertools
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     # to build bundled libdispatch
