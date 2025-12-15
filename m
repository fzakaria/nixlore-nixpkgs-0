From: "Logan Barnett" <logustus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openscad: do not remove CLI for Darwin
Date: Mon, 15 Dec 2025 19:55:37 +0000
Message-ID: <471126.patch.994a1d85fdb7@nixpkgs.nixlore.dev>
In-Reply-To: <471126@nixpkgs.nixlore.dev>
References: <471126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471126/commits/994a1d85fdb7cc360e5ab264b276c202ccb0b657
X-GitHub-Login: LoganBarnett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In its prior form, OpenSCAD would be made available via a typical macOS `.app`
bundle.  OpenSCAD also provides a useful command line interface that is helpful
for automation and other scripted activities.  The `openscad` binary used by the
`.app` bundle works as the CLI.  These changes keep the original `openscad`
binary and add it to `bin` where it will automatically wind up on the `PATH` for
consumers of this package.
---
 pkgs/by-name/op/openscad/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openscad/package.nix b/pkgs/by-name/op/openscad/package.nix
index e914d3043f83..cde2b79f3020 100644
--- a/pkgs/by-name/op/openscad/package.nix
+++ b/pkgs/by-name/op/openscad/package.nix
@@ -168,7 +168,7 @@ stdenv.mkDerivation rec {
   postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
     mkdir $out/Applications
     mv $out/bin/*.app $out/Applications
-    rmdir $out/bin || true
+    ln -s "$out/Applications/OpenSCAD.app/Contents/MacOS/OpenSCAD" "$out/bin/openscad"
 
     mv --target-directory=$out/Applications/OpenSCAD.app/Contents/Resources \
       $out/share/openscad/{examples,color-schemes,locale,libraries,fonts,templates}
