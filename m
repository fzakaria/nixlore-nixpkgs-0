From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vcsh: use autoreconfHook instead of pinning automake116x
Date: Wed, 16 Sep 2026 04:39:06 +0000
Message-ID: <563768.patch.7d0ceaea7799@nixpkgs.nixlore.dev>
In-Reply-To: <563768@nixpkgs.nixlore.dev>
References: <563768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563768/commits/7d0ceaea77997458eea39bface86045f8b0a0067
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the prebuilt files require automake 1.16, whereas autoreconfing before
the build allows it to work fine with newer automake.
---
 pkgs/by-name/vc/vcsh/package.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/vc/vcsh/package.nix b/pkgs/by-name/vc/vcsh/package.nix
index fc141b1777b4..1dd27462ac0e 100644
--- a/pkgs/by-name/vc/vcsh/package.nix
+++ b/pkgs/by-name/vc/vcsh/package.nix
@@ -2,8 +2,7 @@
   lib,
   stdenv,
   fetchurl,
-  autoconf,
-  automake116x,
+  autoreconfHook,
   makeWrapper,
   pkg-config,
   unzip,
@@ -20,9 +19,15 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-M/UME2kNCxwzngKXMYp0cdps7LWVwoS2I/mTrvPts7g=";
   };
 
+  postPatch = ''
+    patchShebangs build-aux/git-version-gen
+  '';
+
   nativeBuildInputs = [
-    autoconf
-    automake116x
+    # The files included in the release tarball require automake 1.16
+    # specifically. Regenerating files with autoreconf allows using newer
+    # versions.
+    autoreconfHook
     makeWrapper
     pkg-config
     unzip
