From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] m1n1: fix platforms
Date: Sun, 26 Apr 2026 03:59:06 +0000
Message-ID: <513576.patch.c992d736096f@nixpkgs.nixlore.dev>
In-Reply-To: <513576@nixpkgs.nixlore.dev>
References: <513576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513576/commits/c992d736096f43564b09a07a5ca64b77e896f7c6
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

M1N1 doesn't actually compile on aarch64-darwin, or any other aarch platform.
It's designed to only be compiled for aarch64-linux. Note this
---
 pkgs/by-name/m1/m1n1/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/m1/m1n1/package.nix b/pkgs/by-name/m1/m1n1/package.nix
index 27d8678a7e93..ba9320acbde9 100644
--- a/pkgs/by-name/m1/m1n1/package.nix
+++ b/pkgs/by-name/m1/m1n1/package.nix
@@ -152,6 +152,6 @@ stdenv.mkDerivation (finalAttrs: {
       asl20
     ];
     maintainers = with lib.maintainers; [ sempiternal-aurora ];
-    platforms = lib.platforms.aarch64;
+    platforms = [ "aarch64-linux" ];
   };
 })
