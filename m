From: "Vladyslav Pekker" <agilesteel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] sbt: limit platforms to those the jre supports
Date: Fri, 14 Aug 2026 21:11:58 +0000
Message-ID: <552788.patch.c73482011760@nixpkgs.nixlore.dev>
In-Reply-To: <552788@nixpkgs.nixlore.dev>
References: <552788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552788/commits/c73482011760ecc868762f4c91fcc41a1a28f612
X-GitHub-Login: agilesteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lib.platforms.unix claimed 45 systems, 37 of which have no jre at all and
so could never have built this.

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/sb/sbt/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sb/sbt/package.nix b/pkgs/by-name/sb/sbt/package.nix
index 59e9fd5cc419..6b673fede851 100644
--- a/pkgs/by-name/sb/sbt/package.nix
+++ b/pkgs/by-name/sb/sbt/package.nix
@@ -78,7 +78,8 @@ stdenv.mkDerivation (finalAttrs: {
       agilesteel
       kashw2
     ];
-    platforms = lib.platforms.unix;
+    # sbt is a launcher script and a jar, so it runs wherever the jre does
+    platforms = jre.meta.platforms;
     mainProgram = "sbt";
   };
 })
