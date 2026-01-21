From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] librsync: split dev, man & lib/bin outputs
Date: Wed, 21 Jan 2026 15:40:03 +0000
Message-ID: <482318.patch.60003853bc72@nixpkgs.nixlore.dev>
In-Reply-To: <482318@nixpkgs.nixlore.dev>
References: <482318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482318/commits/60003853bc72e351fda866e012f7529b98216c91
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librsync/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/li/librsync/package.nix b/pkgs/by-name/li/librsync/package.nix
index c66f3e0a0b3f..45926e867897 100644
--- a/pkgs/by-name/li/librsync/package.nix
+++ b/pkgs/by-name/li/librsync/package.nix
@@ -28,6 +28,15 @@ stdenv.mkDerivation rec {
     popt
   ];
 
+  outputs = [
+    "out"
+    "dev"
+    "man"
+  ]
+  # Avoid cycle dependence between out and lib outputs on Darwin, by using bin
+  # instead of lib
+  ++ (if stdenv.hostPlatform.isDarwin then [ "bin" ] else [ "lib" ]);
+
   meta = {
     description = "Implementation of the rsync remote-delta algorithm";
     homepage = "https://librsync.sourceforge.net/";
