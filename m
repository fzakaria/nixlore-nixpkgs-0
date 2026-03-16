From: "Ryan Braley" <email@ryanbraley.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] add aarch64-linux support to openra
Date: Mon, 16 Mar 2026 04:19:04 +0000
Message-ID: <500294.patch.57753787e014@nixpkgs.nixlore.dev>
In-Reply-To: <500294@nixpkgs.nixlore.dev>
References: <500294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500294/commits/57753787e01440ed5efaabc06c8ed7ddfb4906ee
X-GitHub-Login: rbraley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was tested with `NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1 nix-shell -p openra --impure` on an aarch64-linux machine and it works fine, I think we can add the platform.
---
 pkgs/games/openra/build-engine.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/openra/build-engine.nix b/pkgs/games/openra/build-engine.nix
index 7d03e94caa1f..fcb85b66e4c4 100644
--- a/pkgs/games/openra/build-engine.nix
+++ b/pkgs/games/openra/build-engine.nix
@@ -100,7 +100,7 @@ buildDotnetModule {
     homepage = "https://www.openra.net/";
     license = lib.licenses.gpl3;
     maintainers = [ lib.maintainers.mdarocha ];
-    platforms = [ "x86_64-linux" ];
+    platforms = [ "x86_64-linux" "aarch64-linux" ];
     mainProgram = "openra-ra";
   };
 }
