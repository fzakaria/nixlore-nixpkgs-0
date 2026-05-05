From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/93] arena: remove superflous usage of pname
Date: Tue, 05 May 2026 18:03:56 +0000
Message-ID: <516961.patch.b6f3947399c5@nixpkgs.nixlore.dev>
In-Reply-To: <516961@nixpkgs.nixlore.dev>
References: <516961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516961/commits/b6f3947399c5f006f663aa30c0d147c92d7675eb
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arena/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ar/arena/package.nix b/pkgs/by-name/ar/arena/package.nix
index 5c4cbac0783d..bc6d7d411f37 100644
--- a/pkgs/by-name/ar/arena/package.nix
+++ b/pkgs/by-name/ar/arena/package.nix
@@ -48,19 +48,19 @@ stdenv.mkDerivation rec {
   unpackPhase = ''
     # This is is a tar bomb, i.e. it extract a dozen files and directories to
     # the top-level, so we must create a sub-directory first.
-    mkdir -p $out/lib/${pname}-${version}
-    tar -C $out/lib/${pname}-${version} -xf ${src}
+    mkdir -p $out/lib/arena-${version}
+    tar -C $out/lib/arena-${version} -xf ${src}
 
     # Remove executable bits from data files. This matters for the find command
     # we'll use below to find all bundled engines.
-    chmod -x $out/lib/${pname}-${version}/Engines/*/*.{txt,bin,bmp,zip}
+    chmod -x $out/lib/arena-${version}/Engines/*/*.{txt,bin,bmp,zip}
   '';
 
   buildPhase = ''
     # Arena has (at least) two executables plus a couple of bundled chess
     # engines that we need to patch.
     exes=( $(find $out -name '*x86_64_linux')
-           $(find $out/lib/${pname}-${version}/Engines -type f -perm /u+x)
+           $(find $out/lib/arena-${version}/Engines -type f -perm /u+x)
          )
     for i in "''${exes[@]}"; do
       # Arminius is statically linked.
@@ -75,7 +75,7 @@ stdenv.mkDerivation rec {
 
   installPhase = ''
     mkdir -p $out/bin
-    ln -s $out/lib/${pname}-${version}/Arena_x86_64_linux $out/bin/arena
+    ln -s $out/lib/arena-${version}/Arena_x86_64_linux $out/bin/arena
   '';
 
   dontStrip = true;
