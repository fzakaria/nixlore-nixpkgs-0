From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] telegram-desktop: fix build on darwin
Date: Mon, 30 Nov 2026 02:27:43 +0000
Message-ID: <595331.patch.b20382f533e0@nixpkgs.nixlore.dev>
In-Reply-To: <595331@nixpkgs.nixlore.dev>
References: <595331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595331/commits/b20382f533e0906c792940019c2163ee97421e1b
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../telegram/telegram-desktop/unwrapped.nix               | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
index 5f5ab8153587..fba7dd8a64b3 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch2,
   callPackage,
   rustPlatform,
   cargo,
@@ -45,6 +46,7 @@
   wallet-engine,
   apple-sdk_15,
   swift,
+  darwin,
   nix-update-script,
 }:
 
@@ -69,6 +71,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [
     ./telegram-desktop-opus-dred.patch
+    # Read the macOS widget helper signature from the Mach-O
+    (fetchpatch2 {
+      url = "https://github.com/ilya-fedin/tdesktop/commit/2076fb3173ca7727f5394338827fdfca3c034790.patch?full_index=1";
+      hash = "sha256-+BEhGhxSrGVN+buxCKXX5m3GRH+6XButMquos69otsY=";
+    })
   ];
 
   cargoRoot = "Telegram/ThirdParty/twidget/rust";
@@ -104,6 +111,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     swift
+    darwin.sigtool
   ];
 
   buildInputs = [
