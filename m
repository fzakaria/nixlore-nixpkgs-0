From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] unnethack: 6.0.14 -> 6.0.16
Date: Wed, 14 Oct 2026 13:19:09 +0000
Message-ID: <574006.patch.cb6b52c89c83@nixpkgs.nixlore.dev>
In-Reply-To: <574006@nixpkgs.nixlore.dev>
References: <574006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574006/commits/cb6b52c89c83ad4b5b62e47b2245302a91e43124
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.0.16 cannot load save and bones files from 6.0.14: upstream raised
VERSION_COMPATIBILITY to 6.0.16, as nearly every 6.0.x release has done
(6.0.15 was the one exception). 6.0.16 deletes a 6.0.14 save the first
time it starts under the same player name, so games in progress cannot
be continued after this update.

The curses interface now uses the new status layout by default. Set
OPTIONS=classic_status in ~/.unnethackrc to get the previous one.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/un/unnethack/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/un/unnethack/package.nix b/pkgs/by-name/un/unnethack/package.nix
index 5e112d919a4e..d944d68f59b5 100644
--- a/pkgs/by-name/un/unnethack/package.nix
+++ b/pkgs/by-name/un/unnethack/package.nix
@@ -11,14 +11,14 @@
 
 stdenv.mkDerivation {
   pname = "unnethack";
-  version = "6.0.14";
+  version = "6.0.16";
 
   src = fetchFromGitHub {
     owner = "UnNetHack";
     repo = "UnNetHack";
     # releases are not tagged
-    rev = "c8c1a467bb114fc7cb9967d20ebf389e11e1e7fd";
-    hash = "sha256-45sybOM2zCPCCuHGZ5sEeJzkgcwvi3MhgOC1v1kRwWg=";
+    rev = "7618459ee32b62004efb492ab7ac1b47c6852a80";
+    hash = "sha256-MZdwdjP9J+ZGz44eiMdAdMcBW9RW1HWiiZQ1x4dGyPE=";
   };
 
   patches = [
