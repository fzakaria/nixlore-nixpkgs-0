From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] s6: add execlineSupport
Date: Tue, 29 Sep 2026 03:48:22 +0000
Message-ID: <568105.patch.ca471e39cada@nixpkgs.nixlore.dev>
In-Reply-To: <568105@nixpkgs.nixlore.dev>
References: <568105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568105/commits/ca471e39cadaf9e296b9e428e81fceb0d91b6464
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a85c7e484eb6e182f973ece6c5b6017880df270b)
---
 pkgs/development/skaware-packages/s6/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/skaware-packages/s6/default.nix b/pkgs/development/skaware-packages/s6/default.nix
index 683e8bdf5190..6309193d3b81 100644
--- a/pkgs/development/skaware-packages/s6/default.nix
+++ b/pkgs/development/skaware-packages/s6/default.nix
@@ -3,6 +3,7 @@
   skawarePackages,
   skalibs,
   execline,
+  execlineSupport ? true,
 }:
 
 skawarePackages.buildPackage {
@@ -32,6 +33,8 @@ skawarePackages.buildPackage {
 
   buildInputs = [
     skalibs
+  ]
+  ++ lib.optionals execlineSupport [
     execline
   ];
 
@@ -44,6 +47,9 @@ skawarePackages.buildPackage {
     "--includedir=${placeholder "dev"}/include"
     "--pkgconfdir=${placeholder "dev"}/lib/pkgconfig"
     "--with-sysdeps=${skalibs.lib}/lib/skalibs/sysdeps"
+  ]
+  ++ lib.optionals (!execlineSupport) [
+    "--disable-execline"
   ];
 
   postInstall = ''
