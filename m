From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@sap.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] senv: unmark broken on darwin
Date: Mon, 29 Jun 2026 12:21:55 +0000
Message-ID: <536637.patch.f012cc4b6840@nixpkgs.nixlore.dev>
In-Reply-To: <536637@nixpkgs.nixlore.dev>
References: <536637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536637/commits/f012cc4b6840f0338ce15532157591faa874179e
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested and works on aarch64-darwin now.
---
 pkgs/by-name/se/senv/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/se/senv/package.nix b/pkgs/by-name/se/senv/package.nix
index a930f35ca51f..0ab9db48c73a 100644
--- a/pkgs/by-name/se/senv/package.nix
+++ b/pkgs/by-name/se/senv/package.nix
@@ -25,7 +25,6 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/SpectralOps/senv";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ SuperSandro2000 ];
-    broken = stdenv.hostPlatform.isDarwin; # needs golang.org/x/sys bump
     mainProgram = "senv";
   };
 })
