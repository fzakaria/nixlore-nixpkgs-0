From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] vips: enable tests
Date: Sun, 29 Nov 2026 16:23:49 +0000
Message-ID: <595108.patch.5a584addaf24@nixpkgs.nixlore.dev>
In-Reply-To: <595108@nixpkgs.nixlore.dev>
References: <595108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595108/commits/5a584addaf2437a02df39b33c890bca50dd6e992
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The file with a unicode name that made the hash differ on Darwin was
removed upstream in 8.10.
---
 pkgs/by-name/vi/vips/package.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/vi/vips/package.nix b/pkgs/by-name/vi/vips/package.nix
index aea18ea78a55..3c2b2198abea 100644
--- a/pkgs/by-name/vi/vips/package.nix
+++ b/pkgs/by-name/vi/vips/package.nix
@@ -51,6 +51,9 @@
     && !stdenv.hostPlatform.isFreeBSD
     && !(stdenv.hostPlatform.isRiscV && stdenv.hostPlatform.isLinux),
 
+  # Check inputs
+  bc,
+
   # passthru
   testers,
   nix-update-script,
@@ -75,12 +78,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "libvips";
     repo = "libvips";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Phw1eTZM9JSo200buW4AWCQnWwOWtnPeK3VuCWWgfp8=";
-    # Remove unicode file names which leads to different checksums on HFS+
-    # vs. other filesystems because of unicode normalisation.
-    postFetch = ''
-      rm -r $out/test/test-suite/images/
-    '';
+    hash = "sha256-/5EcYcDuqZt8WXL5934o9ajdfD7E3tBGr+MYsvHM8sM=";
   };
 
   postPatch = ''
@@ -148,6 +146,9 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional withDevDoc (lib.mesonBool "docs" true)
   ++ lib.optional (imagemagick == null) (lib.mesonEnable "magick" false);
 
+  doCheck = true;
+  nativeCheckInputs = [ bc ];
+
   postFixup = ''
     moveToOutput "share/doc" "$devdoc"
   '';
