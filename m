From: "dthelegend" <dthelegend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux-firmware: add parallel to allow use of '-j' flag
Date: Sun, 14 Dec 2025 14:17:53 +0000
Message-ID: <470747.patch.c7da37f0bb83@nixpkgs.nixlore.dev>
In-Reply-To: <470747@nixpkgs.nixlore.dev>
References: <470747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470747/commits/c7da37f0bb8340642f43d7066cd857e5b4e7f089
X-GitHub-Login: dthelegend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update pkgs/by-name/li/linux-firmware/package.nix

Co-authored-by: Michael Daniels <mdaniels5757@gmail.com>
---
 pkgs/by-name/li/linux-firmware/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/li/linux-firmware/package.nix b/pkgs/by-name/li/linux-firmware/package.nix
index 1b5cbb5f71a6..9287e789e89a 100644
--- a/pkgs/by-name/li/linux-firmware/package.nix
+++ b/pkgs/by-name/li/linux-firmware/package.nix
@@ -5,6 +5,7 @@
   python3,
   rdfind,
   which,
+  parallel,
   writeShellScriptBin,
 }:
 let
@@ -40,6 +41,7 @@ stdenvNoCC.mkDerivation rec {
     python3
     rdfind
     which
+    parallel
   ];
 
   installTargets = [
@@ -47,6 +49,7 @@ stdenvNoCC.mkDerivation rec {
     "dedup"
   ];
   makeFlags = [ "DESTDIR=$(out)" ];
+  enableParallelBuilding = true;
 
   # Firmware blobs do not need fixing and should not be modified
   dontFixup = true;
