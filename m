From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] ndi-6: fix build
Date: Wed, 10 Sep 2025 05:23:25 +0000
Message-ID: <441672.patch.5a2d3d44dfa8@nixpkgs.nixlore.dev>
In-Reply-To: <441672@nixpkgs.nixlore.dev>
References: <441672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441672/commits/5a2d3d44dfa863a806d9746eecf249bb16502fd1
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nd/ndi-6/package.nix  | 4 ++--
 pkgs/by-name/nd/ndi-6/version.json | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/nd/ndi-6/package.nix b/pkgs/by-name/nd/ndi-6/package.nix
index 1e121b7e5764..4e1c0a2109c9 100644
--- a/pkgs/by-name/nd/ndi-6/package.nix
+++ b/pkgs/by-name/nd/ndi-6/package.nix
@@ -52,9 +52,9 @@ stdenv.mkDerivation rec {
       patchelf --set-rpath "${avahi}/lib:${stdenv.cc.libc}/lib" "$i"
     done
     rm $out/bin/libndi.so.${majorVersion}
-    ln -s $out/lib/libndi.so.${version} $out/bin/libndi.so.${majorVersion}
+    ln -s $out/lib/libndi.so $out/bin/libndi.so.${majorVersion}
     # Fake ndi version 5 for compatibility with DistroAV (obs plugin using NDI)
-    ln -s $out/lib/libndi.so.${version} $out/bin/libndi.so.5
+    ln -s $out/lib/libndi.so $out/bin/libndi.so.5
     mv include examples $out/
     mkdir -p $out/share/doc/ndi-6
     mv licenses $out/share/doc/ndi-6/licenses
diff --git a/pkgs/by-name/nd/ndi-6/version.json b/pkgs/by-name/nd/ndi-6/version.json
index 15f6b09389ef..edbc456e9e4a 100644
--- a/pkgs/by-name/nd/ndi-6/version.json
+++ b/pkgs/by-name/nd/ndi-6/version.json
@@ -1 +1 @@
-{"hash": "sha256-10pxvHLYbQ1p3NKSTC1I3YAFkPbYSCenXTEWukqy5TY=", "version": "6.2.0"}
+{"hash": "sha256-C99mJkUn+L43+iLt3SuFFLmGilik2D+AoH2+tHnuFNQ=", "version": "6.2.0"}
