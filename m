From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pantheon.gala: 8.4.0-unstable-2026-01-06 -> 8.4.1
Date: Wed, 11 Feb 2026 13:22:45 +0000
Message-ID: <489411.patch.871ac174bf78@nixpkgs.nixlore.dev>
In-Reply-To: <489411@nixpkgs.nixlore.dev>
References: <489411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489411/commits/871ac174bf787fc6de81610d51b176ee80a70fd4
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/elementary/gala/compare/8fb60a9c9b04245913733208df1c061d6c353a35...8.4.1
---
 pkgs/desktops/pantheon/desktop/gala/default.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/desktops/pantheon/desktop/gala/default.nix b/pkgs/desktops/pantheon/desktop/gala/default.nix
index 77ede83f3b64..6d1ed151e028 100644
--- a/pkgs/desktops/pantheon/desktop/gala/default.nix
+++ b/pkgs/desktops/pantheon/desktop/gala/default.nix
@@ -26,17 +26,15 @@
   nix-update-script,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "gala";
-  version = "8.4.0-unstable-2026-01-06";
+  version = "8.4.1";
 
   src = fetchFromGitHub {
     owner = "elementary";
     repo = "gala";
-    # Contains crash fixes for mutter 48.
-    # nixpkgs-update: no auto update
-    rev = "8fb60a9c9b04245913733208df1c061d6c353a35";
-    hash = "sha256-GBNrcUAC7UBdyrqoja81bD1oVHjLXWhnDz3gtjMbjII=";
+    tag = finalAttrs.version;
+    hash = "sha256-CBgrHd9euRuOxBR+hut5J1d0S2qZ5hVU3b8pjJuNG7s=";
   };
 
   depsBuildBuild = [ pkg-config ];
@@ -85,4 +83,4 @@ stdenv.mkDerivation {
     teams = [ lib.teams.pantheon ];
     mainProgram = "gala";
   };
-}
+})
