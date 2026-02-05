From: "Mio" <mio@mio19.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tuxguitar: fix launch on darwin when app bundle path contains space
Date: Thu, 05 Feb 2026 02:27:51 +0000
Message-ID: <487108.patch.422ebea8d1ea@nixpkgs.nixlore.dev>
In-Reply-To: <487108@nixpkgs.nixlore.dev>
References: <487108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487108/commits/422ebea8d1ea973f701d8ffe922242a5d3d736c3
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/tuxguitar/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tu/tuxguitar/package.nix b/pkgs/by-name/tu/tuxguitar/package.nix
index d7f70aed6e93..a5d71b06d907 100644
--- a/pkgs/by-name/tu/tuxguitar/package.nix
+++ b/pkgs/by-name/tu/tuxguitar/package.nix
@@ -187,10 +187,10 @@ maven.buildMavenPackage {
     # Ensure the main executable has execute permissions
     chmod +x $out/Applications/TuxGuitar.app/Contents/MacOS/tuxguitar.sh
 
-    # Symlink doesn't work. We have to create a wrapper script instead
     mkdir -p $out/bin
-    makeWrapper "$out/Applications/TuxGuitar.app/Contents/MacOS/tuxguitar.sh" \
-      "$out/bin/tuxguitar"
+    # the script depends on $0 to work. We wrap it to give it a stable $0 without space. The script doesn't handle $0 containing space correctly.
+    wrapProgram "$out/Applications/TuxGuitar.app/Contents/MacOS/tuxguitar.sh"
+    ln -s $out/Applications/TuxGuitar.app/Contents/MacOS/tuxguitar.sh $out/bin/tuxguitar
   ''
   # Linux: Install traditional layout
   + lib.optionalString stdenv.hostPlatform.isLinux ''
