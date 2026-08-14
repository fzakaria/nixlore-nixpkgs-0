From: "Vladyslav Pekker" <agilesteel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] scalafmt: limit platforms to those the jre supports
Date: Fri, 14 Aug 2026 21:13:21 +0000
Message-ID: <552790.patch.5dbda948933b@nixpkgs.nixlore.dev>
In-Reply-To: <552790@nixpkgs.nixlore.dev>
References: <552790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552790/commits/5dbda948933b15e597689ccd62576f89480772cc
X-GitHub-Login: agilesteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

meta.platforms was absent, so nothing stopped it being offered on systems
with no jre.

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/sc/scalafmt/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sc/scalafmt/package.nix b/pkgs/by-name/sc/scalafmt/package.nix
index b6fe3c6174a3..4b25d1910a69 100644
--- a/pkgs/by-name/sc/scalafmt/package.nix
+++ b/pkgs/by-name/sc/scalafmt/package.nix
@@ -65,5 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
       markus1189
     ];
     mainProgram = "scalafmt";
+    # a jar plus a launcher wrapper, so it runs wherever the jre does
+    platforms = jre.meta.platforms;
   };
 })
