From: "Ryan Braley" <email@ryanbraley.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openra: add aarch64-linux support
Date: Mon, 16 Mar 2026 04:42:22 +0000
Message-ID: <500298.patch.0193af7ce69c@nixpkgs.nixlore.dev>
In-Reply-To: <500298@nixpkgs.nixlore.dev>
References: <500298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500298/commits/0193af7ce69cf00fbec2951ce13d80e6f5ecbbc5
X-GitHub-Login: rbraley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was tested with `NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1 nix-shell -p openra --impure` on
an aarch64-linux machine and it works fine, totally playable. I think we can add the platform.
---
 pkgs/games/openra/build-engine.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/games/openra/build-engine.nix b/pkgs/games/openra/build-engine.nix
index 7d03e94caa1f..a30bd064dfd9 100644
--- a/pkgs/games/openra/build-engine.nix
+++ b/pkgs/games/openra/build-engine.nix
@@ -100,7 +100,10 @@ buildDotnetModule {
     homepage = "https://www.openra.net/";
     license = lib.licenses.gpl3;
     maintainers = [ lib.maintainers.mdarocha ];
-    platforms = [ "x86_64-linux" ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
     mainProgram = "openra-ra";
   };
 }
