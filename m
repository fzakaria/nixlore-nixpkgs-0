From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] haskellPackages.network: fix crash when running inside Wine
Date: Mon, 23 Feb 2026 22:19:27 +0000
Message-ID: <493468.patch.2accbad1227c@nixpkgs.nixlore.dev>
In-Reply-To: <493468@nixpkgs.nixlore.dev>
References: <493468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493468/commits/2accbad1227ce563b8d578ebb43cd8a3e0fb45f6
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes error:
  Network.Socket.setSockOpt:failed(Badprotocoloption(WSAENOPROTOOPT))
---
 .../haskell-modules/configuration-windows.nix     | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-windows.nix b/pkgs/development/haskell-modules/configuration-windows.nix
index f48cedf09555..2072fb9fe1bb 100644
--- a/pkgs/development/haskell-modules/configuration-windows.nix
+++ b/pkgs/development/haskell-modules/configuration-windows.nix
@@ -8,11 +8,16 @@ with haskellLib;
 
 (self: super: {
   # cabal2nix doesn't properly add dependencies conditional on os(windows)
-  network =
-    if pkgs.stdenv.hostPlatform.isWindows then
-      addBuildDepends [ self.temporary ] super.network
-    else
-      super.network;
+  network = lib.pipe super.network [
+    (addBuildDepends [ self.temporary ])
+
+    # https://github.com/haskell/network/pull/605
+    (appendPatch (fetchpatch {
+      name = "dont-frag-wine.patch";
+      url = "https://github.com/haskell/network/commit/ecd94408696117d34d4c13031c30d18033504827.patch";
+      sha256 = "sha256-8LtAkBmgMMMIW6gPYDVuwYck/4fcOf08Hp2zLmsRW2w=";
+    }))
+  ];
 
   # Workaround for
   #   Mingw-w64 runtime failure:
