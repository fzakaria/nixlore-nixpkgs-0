From: "DPDmancul" <davide.peressoni@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] karlyriceditor: apply patch to fix include
Date: Mon, 12 Jan 2026 21:07:17 +0000
Message-ID: <479489.patch.320fe51b1a77@nixpkgs.nixlore.dev>
In-Reply-To: <479489@nixpkgs.nixlore.dev>
References: <479489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479489/commits/320fe51b1a77d589b7c3c7d413210b63feebf540
X-GitHub-Login: DPDmancul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Solves #479462
---
 pkgs/by-name/ka/karlyriceditor/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ka/karlyriceditor/package.nix b/pkgs/by-name/ka/karlyriceditor/package.nix
index 84cfbc99a28e..7bc0030bfd46 100644
--- a/pkgs/by-name/ka/karlyriceditor/package.nix
+++ b/pkgs/by-name/ka/karlyriceditor/package.nix
@@ -29,6 +29,11 @@ stdenv.mkDerivation (finalAttrs: {
     qt6.qtmultimedia
   ];
 
+  postPatch = ''
+    # https://github.com/gyunaev/karlyriceditor/pull/38
+    sed -ie "24i #include <QElapsedTimer>" src/videogenerator.h
+  '';
+
   installPhase = ''
     runHook preInstall
 
