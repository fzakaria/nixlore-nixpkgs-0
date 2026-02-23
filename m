From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] klassy: fix update script
Date: Mon, 23 Feb 2026 16:34:47 +0000
Message-ID: <493388.patch.cef6c4f9e1e0@nixpkgs.nixlore.dev>
In-Reply-To: <493388@nixpkgs.nixlore.dev>
References: <493388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493388/commits/cef6c4f9e1e08342b9c838cabec2831f25b89251
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kl/klassy/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/kl/klassy/package.nix b/pkgs/by-name/kl/klassy/package.nix
index 8a35056e55c5..68ea9fb1f78c 100644
--- a/pkgs/by-name/kl/klassy/package.nix
+++ b/pkgs/by-name/kl/klassy/package.nix
@@ -54,7 +54,9 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "BUILD_QT5" false)
   ];
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "v";
+  };
 
   meta = {
     description = "Highly customizable binary Window Decoration, Application Style and Global Theme plugin for recent versions of the KDE Plasma desktop";
