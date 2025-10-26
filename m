From: "Jasi" <normalc@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] y-cruncher: allow building for all linux platforms
Date: Sun, 26 Oct 2025 23:38:07 +0000
Message-ID: <456036.patch.26e7dec38546@nixpkgs.nixlore.dev>
In-Reply-To: <456036@nixpkgs.nixlore.dev>
References: <456036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456036/commits/26e7dec385460024574b09cb72bb156d3728caf8
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

y-cruncher will automatically use QEMU to run its calculations on non
`x86_64-linux` platforms, it even works for 16K page systems like
Apple silicon macs.
---
 pkgs/by-name/y-/y-cruncher/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/y-/y-cruncher/package.nix b/pkgs/by-name/y-/y-cruncher/package.nix
index d5b90c162be0..42d7e701d9f1 100644
--- a/pkgs/by-name/y-/y-cruncher/package.nix
+++ b/pkgs/by-name/y-/y-cruncher/package.nix
@@ -68,6 +68,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
     maintainers = with lib.maintainers; [ normalcea ];
     mainProgram = "y-cruncher";
-    platforms = [ "x86_64-linux" ];
+    platforms = lib.platforms.linux;
   };
 })
