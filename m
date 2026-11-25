From: "aoli-al" <aoli.al@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] jetbrains-jdk: reuse version+build
Date: Wed, 25 Nov 2026 13:10:27 +0000
Message-ID: <593057.patch.f3661eade49c@nixpkgs.nixlore.dev>
In-Reply-To: <593057@nixpkgs.nixlore.dev>
References: <593057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593057/commits/f3661eade49c702caf90e8c7fcfcc25c84d9b148
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 529db3b43075b8649a3b28776094260c0013e747)
---
 .../compilers/jetbrains-jdk/default.nix           | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/compilers/jetbrains-jdk/default.nix b/pkgs/development/compilers/jetbrains-jdk/default.nix
index 58b655bdf220..de8cc7002efb 100644
--- a/pkgs/development/compilers/jetbrains-jdk/default.nix
+++ b/pkgs/development/compilers/jetbrains-jdk/default.nix
@@ -21,19 +21,20 @@ let
       url = "https://raw.githubusercontent.com/GNOME/gtk/${rev}/gdk/wayland/protocol/gtk-shell.xml";
       hash = hash;
     };
+  # To get the new tag:
+  # git clone https://github.com/jetbrains/jetbrainsruntime
+  # cd jetbrainsruntime
+  # git tag --points-at [revision]
+  # Look for the line that starts with jbr-
+  javaVersion = "25.0.2";
+  build = "329.72";
 in
 callPackage ./common.nix
   {
     inherit jdk debugBuild withJcef;
   }
   {
-    # To get the new tag:
-    # git clone https://github.com/jetbrains/jetbrainsruntime
-    # cd jetbrainsruntime
-    # git tag --points-at [revision]
-    # Look for the line that starts with jbr-
-    javaVersion = "25.0.2";
-    build = "329.72";
+    inherit javaVersion build;
     # run `git log -1 --pretty=%ct` in jdk repo for new value on update
     sourceDateEpoch = 1769205294;
     srcHash = "sha256-K4Izbij+1YO4UERHS0mwGKZX/VtIaxyNPZD068Vf99Q=";
