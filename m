From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mate-panel-with-applets: use structuredAttrs instead of passAsFile
Date: Mon, 23 Mar 2026 16:05:47 +0000
Message-ID: <502698.patch.45e5bee34b4a@nixpkgs.nixlore.dev>
In-Reply-To: <502698@nixpkgs.nixlore.dev>
References: <502698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502698/commits/45e5bee34b4aa723760d26736ad3208a3035cc6b
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mate-panel-with-applets/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/mate-panel-with-applets/package.nix b/pkgs/by-name/ma/mate-panel-with-applets/package.nix
index f82cecaef779..b782364e3a79 100644
--- a/pkgs/by-name/ma/mate-panel-with-applets/package.nix
+++ b/pkgs/by-name/ma/mate-panel-with-applets/package.nix
@@ -43,7 +43,6 @@ stdenv.mkDerivation {
     mate-panel.man
   ]
   ++ selectedApplets;
-  passAsFile = [ "paths" ];
 
   nativeBuildInputs = [
     glib
@@ -68,7 +67,7 @@ stdenv.mkDerivation {
     runHook preInstall
 
     mkdir -p $out
-    for i in $(cat $pathsPath); do
+    for i in "''${paths[@]}"; do
       ${lndir}/bin/lndir -silent $i $out
     done
 
@@ -84,5 +83,7 @@ stdenv.mkDerivation {
     )
   '';
 
+  __structuredAttrs = true;
+
   inherit (mate-panel) meta;
 }
