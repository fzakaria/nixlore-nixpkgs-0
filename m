From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pantheon.switchboard-with-plugs: use structuredAttrs instead of passAsFile
Date: Tue, 11 Aug 2026 12:54:37 +0000
Message-ID: <551482.patch.8e8631042e92@nixpkgs.nixlore.dev>
In-Reply-To: <551482@nixpkgs.nixlore.dev>
References: <551482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551482/commits/8e8631042e92e5f890823a24a42fe4e3a147d94e
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/pantheon/apps/switchboard/wrapper.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/desktops/pantheon/apps/switchboard/wrapper.nix b/pkgs/desktops/pantheon/apps/switchboard/wrapper.nix
index 1bcb7cd0d9cb..f95d1cdb63cd 100644
--- a/pkgs/desktops/pantheon/apps/switchboard/wrapper.nix
+++ b/pkgs/desktops/pantheon/apps/switchboard/wrapper.nix
@@ -32,8 +32,6 @@ stdenv.mkDerivation {
   ]
   ++ selectedPlugs;
 
-  passAsFile = [ "paths" ];
-
   nativeBuildInputs = [
     glib
     lndir
@@ -52,7 +50,7 @@ stdenv.mkDerivation {
 
   installPhase = ''
     mkdir -p $out
-    for i in $(cat $pathsPath); do
+    for i in "''${paths[@]}"; do
       lndir -silent $i $out
     done
 
@@ -68,5 +66,7 @@ stdenv.mkDerivation {
     )
   '';
 
+  __structuredAttrs = true;
+
   inherit (switchboard) meta;
 }
