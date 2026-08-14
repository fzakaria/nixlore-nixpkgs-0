From: "Vladyslav Pekker" <agilesteel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] giter8: limit platforms to those the jre supports
Date: Fri, 14 Aug 2026 21:07:20 +0000
Message-ID: <552785.patch.3f7178afe7fd@nixpkgs.nixlore.dev>
In-Reply-To: <552785@nixpkgs.nixlore.dev>
References: <552785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552785/commits/3f7178afe7fde71663a9563d52f6da44b48e88b9
X-GitHub-Login: agilesteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

meta.platforms was absent rather than wrong, and check-meta only applies
the platform check when the attribute exists, so giter8 was offered on
every system including those with no jre.

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/gi/giter8/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gi/giter8/package.nix b/pkgs/by-name/gi/giter8/package.nix
index 5c1d7136769e..5113eac3bad5 100644
--- a/pkgs/by-name/gi/giter8/package.nix
+++ b/pkgs/by-name/gi/giter8/package.nix
@@ -67,5 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = [ lib.maintainers.agilesteel ];
     changelog = "https://github.com/foundweekends/giter8/releases/tag/v${version}";
     mainProgram = "g8";
+    # a jar plus a launcher wrapper, so it runs wherever the jre does
+    platforms = jre.meta.platforms;
   };
 })
