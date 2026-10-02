From: "SkohTV" <contact@skoh.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] bibletime: modernize
Date: Fri, 02 Oct 2026 10:58:07 +0000
Message-ID: <569398.patch.e4667d8d81c4@nixpkgs.nixlore.dev>
In-Reply-To: <569398@nixpkgs.nixlore.dev>
References: <569398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569398/commits/e4667d8d81c444126833dc4c833449167b890997
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bibletime/package.nix | 21 ++++++---------------
 1 file changed, 6 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/bi/bibletime/package.nix b/pkgs/by-name/bi/bibletime/package.nix
index 142306fd6ed1..8c2e8453f3d3 100644
--- a/pkgs/by-name/bi/bibletime/package.nix
+++ b/pkgs/by-name/bi/bibletime/package.nix
@@ -16,15 +16,6 @@
   fetchpatch,
 }:
 
-let
-  inherit (qt6)
-    qtbase
-    qtsvg
-    qttools
-    qtspeech
-    wrapQtAppsHook
-    ;
-in
 stdenv.mkDerivation (finalAttrs: {
   pname = "bibletime";
   version = "3.2.0";
@@ -32,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "bibletime";
     repo = "bibletime";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-UYR+7yGe3skNsqRbZNpwnOVHvFjmViVvm40hdHZeTXk=";
   };
 
@@ -49,17 +40,17 @@ stdenv.mkDerivation (finalAttrs: {
     gettext
     libxslt
     pkg-config
-    wrapQtAppsHook
+    qt6.wrapQtAppsHook
     perlPackages.Po4a
   ];
 
   buildInputs = [
     boost
     clucene-core_2
-    qtbase
-    qtsvg
-    qttools
-    qtspeech
+    qt6.qtbase
+    qt6.qtsvg
+    qt6.qttools
+    qt6.qtspeech
     sword
   ];
 
