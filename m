From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eggdrop: 1.9.5 -> 1.10.1
Date: Wed, 06 May 2026 23:07:52 +0000
Message-ID: <517472.patch.43f024ba3d0a@nixpkgs.nixlore.dev>
In-Reply-To: <517472@nixpkgs.nixlore.dev>
References: <517472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517472/commits/43f024ba3d0ac316e5cbec9bf9a2e0dd87c1641e
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/eg/eggdrop/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/eg/eggdrop/package.nix b/pkgs/by-name/eg/eggdrop/package.nix
index f7270926c323..95184cc39a82 100644
--- a/pkgs/by-name/eg/eggdrop/package.nix
+++ b/pkgs/by-name/eg/eggdrop/package.nix
@@ -2,19 +2,23 @@
   lib,
   stdenv,
   fetchurl,
+  openssl,
   tcl,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "eggdrop";
-  version = "1.9.5";
+  version = "1.10.1";
 
   src = fetchurl {
     url = "https://ftp.eggheads.org/pub/eggdrop/source/${lib.versions.majorMinor finalAttrs.version}/eggdrop-${finalAttrs.version}.tar.gz";
-    hash = "sha256-4mkY6opk2YV1ecW2DGYaM38gdz7dgwhrNWUlvrWBc2o=";
+    hash = "sha256-pc33RE14HC/09dC+FCAvXQlx4AOHGBpJtyUFf+lTEtU=";
   };
 
-  buildInputs = [ tcl ];
+  buildInputs = [
+    openssl
+    tcl
+  ];
 
   hardeningDisable = [ "format" ];
 
@@ -37,5 +41,6 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.unix;
     homepage = "https://www.eggheads.org";
     description = "Internet Relay Chat (IRC) bot";
+    maintainers = with lib.maintainers; [ EpicEric ];
   };
 })
