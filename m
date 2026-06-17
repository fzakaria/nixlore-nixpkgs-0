From: "Martin Weinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "texlive: add historic TeX mirrors to mirrors.nix"
Date: Wed, 17 Jun 2026 23:32:20 +0000
Message-ID: <532817.patch.a1e1d568ac8b@nixpkgs.nixlore.dev>
In-Reply-To: <532817@nixpkgs.nixlore.dev>
References: <532817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532817/commits/a1e1d568ac8b2660dc970ba25982a9f08fafed19
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchurl/mirrors.nix        | 11 -----------
 pkgs/tools/typesetting/tex/texlive/bin.nix     |  5 ++++-
 pkgs/tools/typesetting/tex/texlive/default.nix |  3 ++-
 3 files changed, 6 insertions(+), 13 deletions(-)

diff --git a/pkgs/build-support/fetchurl/mirrors.nix b/pkgs/build-support/fetchurl/mirrors.nix
index 5d7ebc7cd87b..f9f5b25557d2 100644
--- a/pkgs/build-support/fetchurl/mirrors.nix
+++ b/pkgs/build-support/fetchurl/mirrors.nix
@@ -332,17 +332,6 @@
     "https://test.pypi.io/packages/source/"
   ];
 
-  # TeX historic archive (see https://tug.org/historic/)
-  texhistoric = [
-    "https://ftp.math.utah.edu/pub/tex/historic/"
-    "https://texlive.info/historic/"
-    "https://ftp.tu-chemnitz.de/pub/tug/historic/"
-    "https://pi.kwarc.info/historic/"
-    "https://mirrors.tuna.tsinghua.edu.cn/tex-historic-archive/"
-    "https://mirror.nju.edu.cn/tex-historic/"
-    "ftp://tug.org/texlive/historic/"
-  ];
-
   ### Linux distros
 
   # CentOS
diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix
index c41fa32391ae..e115c7d436a2 100644
--- a/pkgs/tools/typesetting/tex/texlive/bin.nix
+++ b/pkgs/tools/typesetting/tex/texlive/bin.nix
@@ -143,7 +143,10 @@ let
   common = {
     # initial TeX Live 2025 release
     # src = fetchurl {
-    #   url = "mirror://texhistoric/systems/texlive/${year}/texlive-${year}0308-source.tar.xz";
+    #   urls = [
+    #     "http://ftp.math.utah.edu/pub/tex/historic/systems/texlive/${year}/texlive-${year}0308-source.tar.xz"
+    #     "ftp://tug.ctan.org/pub/tex/historic/systems/texlive/${year}/texlive-${year}0308-source.tar.xz"
+    #   ];
     #   hash = "sha256-//2xo9FDwXekOYoiKaQNaojxgJjl9tz9V2SMnyQXSQ8=";
     # };
 
diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
index 092d41f98e5e..c819f4b32112 100644
--- a/pkgs/tools/typesetting/tex/texlive/default.nix
+++ b/pkgs/tools/typesetting/tex/texlive/default.nix
@@ -156,7 +156,8 @@ let
         [
           # tlnet-final snapshot; used when texlive.tlpdb is frozen
           # the TeX Live yearly freeze typically happens in mid-March
-          "mirror://texhistoric/systems/texlive/${toString version.texliveYear}/tlnet-final"
+          "http://ftp.math.utah.edu/pub/tex/historic/systems/texlive/${toString version.texliveYear}/tlnet-final"
+          "ftp://tug.org/texlive/historic/${toString version.texliveYear}/tlnet-final"
         ]
       else
         [
