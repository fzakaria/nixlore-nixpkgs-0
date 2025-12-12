From: "Matt McHenry" <github@matt.mchenryfamily.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] eclipses: minor cleanups
Date: Fri, 12 Dec 2025 00:59:40 +0000
Message-ID: <470029.patch.b4146ca568a7@nixpkgs.nixlore.dev>
In-Reply-To: <470029@nixpkgs.nixlore.dev>
References: <470029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470029/commits/b4146ca568a746995eb59ec5e6570813a327c4fa
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* remove unused arguments

* clean up documentation comment for update.sh a bit
---
 pkgs/applications/editors/eclipse/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/editors/eclipse/default.nix b/pkgs/applications/editors/eclipse/default.nix
index c43d9cb3179d..5eb5d8029bef 100644
--- a/pkgs/applications/editors/eclipse/default.nix
+++ b/pkgs/applications/editors/eclipse/default.nix
@@ -11,10 +11,8 @@
   zlib,
   glib,
   gtk3,
-  gtk2,
   libXtst,
   jdk,
-  jdk8,
   gsettings-desktop-schemas,
   webkitgtk_4_1 ? null, # for internal web browser
   buildEnv,
@@ -22,10 +20,12 @@
   callPackage,
 }:
 
-# use ./update.sh to help with updating for each quarterly release
+# ./update.sh fully automates updating for each quarterly release.  you can run
+# it manually, or wait for https://nix-community.github.io/nixpkgs-update/ to do
+# so.
 #
-# then, to test:
-# for e in cpp dsl embedcpp modeling platform sdk java jee committers rcp; do for s in pkgs pkgsCross.aarch64-multiplatform; do echo; echo $s $e; nix-build -A ${s}.eclipses.eclipse-${e} -o eclipse-${s}-${e}; done; done
+# then, to test (on x86_64):
+# for e in $(cat pkgs/applications/editors/eclipse/eclipses.json | jq '.eclipses | keys | .[] | ascii_downcase' -r); do for s in pkgs pkgsCross.aarch64-multiplatform; do echo; echo $s $e; nix-build -A ${s}.eclipses.eclipse-${e} -o eclipse-${s}-${e}; done; done
 
 let
   eclipses = lib.trivial.importJSON ./eclipses.json;
