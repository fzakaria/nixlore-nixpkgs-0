From: "Olli Helenius" <liff@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] supercollider: add qtwayland
Date: Sun, 17 Aug 2025 10:36:09 +0000
Message-ID: <434444.patch.ad7685572bcb@nixpkgs.nixlore.dev>
In-Reply-To: <434444@nixpkgs.nixlore.dev>
References: <434444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434444/commits/ad7685572bcbb75c0ebcc1a0fb2473ec852ca04e
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/supercollider/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/supercollider/default.nix b/pkgs/development/interpreters/supercollider/default.nix
index f67e40685363..6c4b3810e358 100644
--- a/pkgs/development/interpreters/supercollider/default.nix
+++ b/pkgs/development/interpreters/supercollider/default.nix
@@ -15,6 +15,7 @@
   qtbase,
   qttools,
   qtwebengine,
+  qtwayland,
   readline,
   qtwebsockets,
   wrapQtAppsHook,
@@ -72,7 +73,10 @@ stdenv.mkDerivation (finalAttrs: {
     qtwebsockets
     readline
   ]
-  ++ lib.optional (!stdenv.hostPlatform.isDarwin) alsa-lib;
+  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
+    alsa-lib
+    qtwayland
+  ];
 
   hardeningDisable = [ "stackprotector" ];
 
