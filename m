From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] sunshine: fix eval on unsupported systems
Date: Tue, 11 Aug 2026 21:00:53 +0000
Message-ID: <551622.patch.c7be74d1fddb@nixpkgs.nixlore.dev>
In-Reply-To: <551622@nixpkgs.nixlore.dev>
References: <551622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551622/commits/c7be74d1fddbf2e74c1188c049e66c315af7b11a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 535a749b97bf8f3298d6ce02b8274d6648fe8cbe)
---
 pkgs/by-name/su/sunshine/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/su/sunshine/package.nix b/pkgs/by-name/su/sunshine/package.nix
index 1a285cb4279d..793728b6c467 100644
--- a/pkgs/by-name/su/sunshine/package.nix
+++ b/pkgs/by-name/su/sunshine/package.nix
@@ -328,6 +328,10 @@ stdenv'.mkDerivation (finalAttrs: {
       devusb
       anish
     ];
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "aarch64-darwin"
+    ];
   };
 })
