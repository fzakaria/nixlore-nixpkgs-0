From: "Marc Bornand" <dev.mbornand@systemb.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] qemu: add cacert to nativeBuildInputs
Date: Thu, 29 Oct 2026 23:24:51 +0000
Message-ID: <580722.patch.1febd5d545f5@nixpkgs.nixlore.dev>
In-Reply-To: <580722@nixpkgs.nixlore.dev>
References: <580722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580722/commits/1febd5d545f53e73e420e83d89e3a3aa7977bf18
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qe/qemu/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/qe/qemu/package.nix b/pkgs/by-name/qe/qemu/package.nix
index be5822e4ef36..69fccfd48e5a 100644
--- a/pkgs/by-name/qe/qemu/package.nix
+++ b/pkgs/by-name/qe/qemu/package.nix
@@ -9,6 +9,7 @@
   glib,
   buildPackages,
   pixman,
+  cacert,
   vde2,
   alsa-lib,
   flex,
@@ -153,6 +154,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals hexagonSupport [ pkg-config ];
 
   nativeBuildInputs = [
+    cacert
     makeWrapper
     removeReferencesTo
     pkg-config
