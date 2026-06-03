From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] tup: use installShellFiles
Date: Wed, 03 Jun 2026 10:33:41 +0000
Message-ID: <527507.patch.04088caaa61d@nixpkgs.nixlore.dev>
In-Reply-To: <527507@nixpkgs.nixlore.dev>
References: <527507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527507/commits/04088caaa61db9aaa944fe5997a0a13e96827746
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/tup/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tu/tup/package.nix b/pkgs/by-name/tu/tup/package.nix
index 0cc063b113d8..4e13a8682398 100644
--- a/pkgs/by-name/tu/tup/package.nix
+++ b/pkgs/by-name/tu/tup/package.nix
@@ -7,6 +7,7 @@
   pkg-config,
   sqlite,
   pcre2,
+  installShellFiles,
 }:
 
 let
@@ -28,7 +29,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-biVR932wHiUG56mvXoKWFzrzpkclbW9RWM4vY1+OMZ0=";
   };
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    pkg-config
+    installShellFiles
+  ];
   buildInputs = [
     fuse
     pcre2
@@ -77,8 +81,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   installPhase = ''
     runHook preInstall
-    install -D tup -t $bin/bin/
-    install -D tup.1 -t $man/share/man/man1/
+    installBin tup
+    installManPage tup.1
     runHook postInstall
   '';
 
