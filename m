From: "Vladyslav Pekker" <agilesteel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] ammonite: limit platforms to those the jre supports
Date: Fri, 14 Aug 2026 21:04:35 +0000
Message-ID: <552781.patch.9b95c2963108@nixpkgs.nixlore.dev>
In-Reply-To: <552781@nixpkgs.nixlore.dev>
References: <552781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552781/commits/9b95c2963108b0ac7a36ba67372ee4debc56c422
X-GitHub-Login: agilesteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lib.platforms.all claimed 79 systems for a shell script running a jar.

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/development/tools/ammonite/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/ammonite/default.nix b/pkgs/development/tools/ammonite/default.nix
index a0aa745393c5..a681158d4f5d 100644
--- a/pkgs/development/tools/ammonite/default.nix
+++ b/pkgs/development/tools/ammonite/default.nix
@@ -102,7 +102,8 @@ let
           agilesteel
           tbutter
         ];
-        platforms = lib.platforms.all;
+        # a launcher script running a jar, so it runs wherever the jre does
+        platforms = jre.meta.platforms;
       };
     };
 in
