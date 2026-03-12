From: "Phillip Susemiehl" <psusemiehl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mcrl2: added wrapper
Date: Thu, 12 Mar 2026 11:56:15 +0000
Message-ID: <499239.patch.ca60c04e7b02@nixpkgs.nixlore.dev>
In-Reply-To: <499239@nixpkgs.nixlore.dev>
References: <499239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499239/commits/ca60c04e7b0213e04c783bdc91566f7ef77a21fc
X-GitHub-Login: backspace-phill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mcrl2/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mc/mcrl2/package.nix b/pkgs/by-name/mc/mcrl2/package.nix
index c08219fe7d18..eda177c67e3d 100644
--- a/pkgs/by-name/mc/mcrl2/package.nix
+++ b/pkgs/by-name/mc/mcrl2/package.nix
@@ -8,6 +8,7 @@
   qt6,
   boost,
   ninja,
+  makeWrapper,
 }:
 
 stdenv.mkDerivation rec {
@@ -23,6 +24,8 @@ stdenv.mkDerivation rec {
   postInstall = lib.optional stdenv.hostPlatform.isDarwin ''
     mkdir $out/Applications
     mv $out/mCRL2.app $out/Applications
+    mkdir $out/bin
+    makeWrapper "$out/Applications/mCRL2.app/Contents/MacOS/mCRL2" "$out/bin/mcrl2ide"
   '';
 
   postFixup = lib.optional stdenv.hostPlatform.isDarwin ''
@@ -52,7 +55,8 @@ stdenv.mkDerivation rec {
     libGL
     qt6.qtbase
     boost
-  ];
+  ]
+  ++ lib.optional stdenv.hostPlatform.isDarwin [ makeWrapper ];
 
   dontWrapQtApps = true;
 
