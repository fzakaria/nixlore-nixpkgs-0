From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xterm: wrap `uxterm` and `koi8rxterm` scripts with programs it uses
Date: Sun, 01 Feb 2026 17:39:50 +0000
Message-ID: <485982.patch.58c08f719fcc@nixpkgs.nixlore.dev>
In-Reply-To: <485982@nixpkgs.nixlore.dev>
References: <485982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485982/commits/58c08f719fcc9c01cabd15ade3c57a1d10c568d6
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The scripts execute sed, awk, locale, sh and xterm, so this change makes
them self-contained
---
 pkgs/by-name/xt/xterm/package.nix | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/xt/xterm/package.nix b/pkgs/by-name/xt/xterm/package.nix
index 6469a9415881..0afbbd0735d0 100644
--- a/pkgs/by-name/xt/xterm/package.nix
+++ b/pkgs/by-name/xt/xterm/package.nix
@@ -20,6 +20,10 @@
   pkgsCross,
   gitUpdater,
   enableDecLocator ? true,
+  gnused,
+  gawk,
+  glibc,
+  bashNonInteractive,
 }:
 
 stdenv.mkDerivation rec {
@@ -95,7 +99,18 @@ stdenv.mkDerivation rec {
 
   postInstall = ''
     for bin in $out/bin/*; do
-      wrapProgram $bin --set XAPPLRESDIR $out/lib/X11/app-defaults/
+      wrapProgramArgs=(--set XAPPLRESDIR $out/lib/X11/app-defaults/)
+      if [[ $bin =~ (u|koi8r)xterm ]]; then
+        wrapProgramArgs+=(--prefix PATH : $out/bin:${
+          lib.makeBinPath [
+            gnused
+            gawk
+            glibc
+            bashNonInteractive
+          ]
+        })
+      fi
+      wrapProgram $bin "''${wrapProgramArgs[@]}"
     done
 
     install -D -t $out/share/applications xterm.desktop
