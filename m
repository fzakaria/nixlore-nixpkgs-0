From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] yquake2: fix build with GCC 15
Date: Sat, 21 Feb 2026 12:15:48 +0000
Message-ID: <492744.patch.b2236f4a585c@nixpkgs.nixlore.dev>
In-Reply-To: <492744@nixpkgs.nixlore.dev>
References: <492744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492744/commits/b2236f4a585c31438718a76165aa854ca4001fe7
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/quake2/yquake2/games.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/games/quake2/yquake2/games.nix b/pkgs/games/quake2/yquake2/games.nix
index 86cd05f6c7d8..3d3f11032438 100644
--- a/pkgs/games/quake2/yquake2/games.nix
+++ b/pkgs/games/quake2/yquake2/games.nix
@@ -48,6 +48,12 @@ let
         rev = "${lib.toUpper id}_${builtins.replaceStrings [ "." ] [ "_" ] version}";
       };
 
+      env =
+        # Uses `false` and `true` as enum constants, which are keywords in C23 (GCC 15 default)
+        lib.optionalAttrs stdenv.cc.isGNU {
+          NIX_CFLAGS_COMPILE = "-std=gnu17";
+        };
+
       installPhase = ''
         runHook preInstall
         mkdir -p $out/lib/yquake2/${id}
