From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.iscream: fix build with more robust filtering
Date: Thu, 13 Aug 2026 19:44:57 +0000
Message-ID: <552391.patch.dd497f7abd3c@nixpkgs.nixlore.dev>
In-Reply-To: <552391@nixpkgs.nixlore.dev>
References: <552391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552391/commits/dd497f7abd3c3eb291e9b23374ea50c62040c0c6
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 2f079bbfeba5..13052380991b 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -2530,9 +2530,15 @@ let
     iscream = old.iscream.overrideAttrs (attrs: {
       # https://huishenlab.github.io/iscream/articles/htslib.html
       # Rhtslib (in LinkingTo) is not needed if we provide a proper htslib
-      propagatedBuildInputs =
-        builtins.filter (el: el != pkgs.rPackages.Rhtslib) attrs.propagatedBuildInputs
-        ++ [ pkgs.htslib ];
+      nativeBuildInputs = builtins.filter (el: el.pname != "Rhtslib") attrs.nativeBuildInputs;
+      propagatedBuildInputs = builtins.filter (el: el.pname != "Rhtslib") attrs.propagatedBuildInputs;
+
+      buildInputs = (attrs.buildInputs or [ ]) ++ [ pkgs.htslib ];
+
+      postPatch = ''
+        substituteInPlace "DESCRIPTION" \
+          --replace-fail ", Rhtslib" ""
+      '';
     });
 
     littler = old.littler.overrideAttrs (attrs: {
