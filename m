From: "Vladyslav Pekker" <agilesteel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] coursier: limit platforms to those the jre supports
Date: Fri, 14 Aug 2026 21:06:34 +0000
Message-ID: <552784.patch.32dc321aa955@nixpkgs.nixlore.dev>
In-Reply-To: <552784@nixpkgs.nixlore.dev>
References: <552784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552784/commits/32dc321aa955eedcaac8e5c69aca600231cc5a2a
X-GitHub-Login: agilesteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lib.platforms.all claimed 79 systems, x86_64-windows among them, for a
wrapped shell script that needs a jre and sets LD_LIBRARY_PATH.

Deriving it means scala-runners, which overrides the jre with jdk8, gets
the four systems jdk8 supports rather than inheriting a list asserted
independently of the jre in use.

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/co/coursier/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/coursier/package.nix b/pkgs/by-name/co/coursier/package.nix
index 0633908d5fe9..f2b13b578e5c 100644
--- a/pkgs/by-name/co/coursier/package.nix
+++ b/pkgs/by-name/co/coursier/package.nix
@@ -75,6 +75,7 @@ stdenv.mkDerivation rec {
       adelbertc
       agilesteel
     ];
-    platforms = lib.platforms.all;
+    # a shell script wrapping a java launcher, so it runs wherever the jre does
+    platforms = jre.meta.platforms;
   };
 }
