From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dnd-tools: fix update script
Date: Sat, 21 Nov 2026 18:38:03 +0000
Message-ID: <591405.patch.b11e3c15b20c@nixpkgs.nixlore.dev>
In-Reply-To: <591405@nixpkgs.nixlore.dev>
References: <591405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591405/commits/b11e3c15b20c065ac1174fb13152e1fed0835661
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/dn/dnd-tools/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/dn/dnd-tools/package.nix b/pkgs/by-name/dn/dnd-tools/package.nix
index bbe7b2c3316a..264f74a3424b 100644
--- a/pkgs/by-name/dn/dnd-tools/package.nix
+++ b/pkgs/by-name/dn/dnd-tools/package.nix
@@ -3,6 +3,7 @@
   fetchFromGitLab,
   fetchpatch,
   lib,
+  unstableGitUpdater,
 }:
 
 python3.pkgs.buildPythonApplication {
@@ -29,6 +30,9 @@ python3.pkgs.buildPythonApplication {
     setuptools
   ];
 
+  # Upstream has no tags
+  passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
+
   meta = {
     homepage = "https://gitlab.com/savagezen/dnd-tools";
     description = "Set of interactive command line tools for Dungeons and Dragons 5th Edition";
