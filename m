From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] verbiste: don't build gtk2 app
Date: Thu, 30 Jul 2026 01:46:22 +0000
Message-ID: <547276.patch.82cc71b60568@nixpkgs.nixlore.dev>
In-Reply-To: <547276@nixpkgs.nixlore.dev>
References: <547276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547276/commits/82cc71b605683de3fd7de50ac693471ba508c8f8
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GTK2 is being removed from Nixpkgs, so we avoid building the graphical
application interface while retaining the command line.
---
 pkgs/by-name/ve/verbiste/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ve/verbiste/package.nix b/pkgs/by-name/ve/verbiste/package.nix
index a579468c2f2d..9f954681b75d 100644
--- a/pkgs/by-name/ve/verbiste/package.nix
+++ b/pkgs/by-name/ve/verbiste/package.nix
@@ -3,7 +3,6 @@
   stdenv,
   fetchurl,
   pkg-config,
-  gtk2,
   libxml2,
 }:
 
@@ -18,10 +17,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ pkg-config ];
 
-  buildInputs = [
-    gtk2
-    libxml2
-  ];
+  buildInputs = [ libxml2 ];
+
+  configureFlags = [ "--without-gtk-app" ];
 
   enableParallelBuilding = true;
 
