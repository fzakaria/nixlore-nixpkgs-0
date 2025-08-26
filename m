From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop gm6k
Date: Tue, 26 Aug 2025 11:10:04 +0000
Message-ID: <437082.patch.699e441c42dc@nixpkgs.nixlore.dev>
In-Reply-To: <437082@nixpkgs.nixlore.dev>
References: <437082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437082/commits/699e441c42dc391a1ff0b8731d2a7a5af975ae54
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not actively maintaining their packages. While there is *some* activity
on GitHub and in the Nixpkgs repo, none of that is related to
maintaining the packages they're listed for.

The contribution guidelines say:

> We would typically look at it if we notice that the author hasn't
reacted to package-related notifications for more than 3 months.

There has been no activity on 5 update PRs to `minetest-mapserver`.
`luci-go` is 10 months outdated, with a lot of activity upstream and
failing to build since March this year.
---
 maintainers/maintainer-list.nix                      | 4 ----
 pkgs/by-name/al/alsa-lib-with-plugins/package.nix    | 1 -
 pkgs/by-name/lu/luci-go/package.nix                  | 1 -
 pkgs/by-name/mi/minetest-mapserver/package.nix       | 1 -
 pkgs/development/python-modules/pyldavis/default.nix | 1 -
 5 files changed, 8 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 388a3a8a1332..d3477161efbe 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9434,10 +9434,6 @@
     githubId = 47015416;
     name = "globule655";
   };
-  gm6k = {
-    email = "nix@quidecco.pl";
-    name = "Isidor Zeuner";
-  };
   gmacon = {
     name = "George Macon";
     matrix = "@gmacon:matrix.org";
diff --git a/pkgs/by-name/al/alsa-lib-with-plugins/package.nix b/pkgs/by-name/al/alsa-lib-with-plugins/package.nix
index fb634fa5195e..d1d397132ba5 100644
--- a/pkgs/by-name/al/alsa-lib-with-plugins/package.nix
+++ b/pkgs/by-name/al/alsa-lib-with-plugins/package.nix
@@ -19,7 +19,6 @@ runCommand "${alsa-lib.pname}-${alsa-lib.version}"
       description = "Wrapper to ease access to ALSA plugins";
       mainProgram = "aserver";
       platforms = platforms.linux;
-      maintainers = with maintainers; [ gm6k ];
     };
     outputs = alsa-lib.outputs;
   }
diff --git a/pkgs/by-name/lu/luci-go/package.nix b/pkgs/by-name/lu/luci-go/package.nix
index b48f09c251ea..f92ead2934e1 100644
--- a/pkgs/by-name/lu/luci-go/package.nix
+++ b/pkgs/by-name/lu/luci-go/package.nix
@@ -45,6 +45,5 @@ buildGoModule {
     homepage = "${git-repo}/";
     changelog = "${git-repo}/+log?s=${commit}";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ gm6k ];
   };
 }
diff --git a/pkgs/by-name/mi/minetest-mapserver/package.nix b/pkgs/by-name/mi/minetest-mapserver/package.nix
index f64d4fe658c2..34a2576deb50 100644
--- a/pkgs/by-name/mi/minetest-mapserver/package.nix
+++ b/pkgs/by-name/mi/minetest-mapserver/package.nix
@@ -27,6 +27,5 @@ buildGoModule rec {
       cc-by-sa-30
     ];
     platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ gm6k ];
   };
 }
diff --git a/pkgs/development/python-modules/pyldavis/default.nix b/pkgs/development/python-modules/pyldavis/default.nix
index 8b26af56615c..d9fe6d3c0dd8 100644
--- a/pkgs/development/python-modules/pyldavis/default.nix
+++ b/pkgs/development/python-modules/pyldavis/default.nix
@@ -43,7 +43,6 @@ buildPythonPackage rec {
   meta = with lib; {
     homepage = "https://github.com/bmabey/pyLDAvis";
     description = "Python library for interactive topic model visualization";
-    maintainers = with lib.maintainers; [ gm6k ];
     license = licenses.bsd3;
     sourceProvenance = with sourceTypes; [ fromSource ];
     platforms = platforms.all;
