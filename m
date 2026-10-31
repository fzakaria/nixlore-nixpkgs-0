From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/32] soapyremote: move patches uppwards a bit
Date: Sat, 31 Oct 2026 12:31:43 +0000
Message-ID: <581390.patch.39b76a912184@nixpkgs.nixlore.dev>
In-Reply-To: <581390@nixpkgs.nixlore.dev>
References: <581390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581390/commits/39b76a912184bf9e505929505fcaf6a9872d1fb2
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make version bumps that include patches addition / removal have
a diff hunk that includes both changes together. Also, make it
easier for reviewers to spot that a patch is kept as included
when it should have in fact disappear along with the version
bump.
---
 pkgs/by-name/so/soapyremote/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/so/soapyremote/package.nix b/pkgs/by-name/so/soapyremote/package.nix
index dfe6cf263db9..9ae36f82d363 100644
--- a/pkgs/by-name/so/soapyremote/package.nix
+++ b/pkgs/by-name/so/soapyremote/package.nix
@@ -19,12 +19,6 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-uekElbcbX2P5TEufWEoP6tgUM/4vxgSQZu8qaBCSo18=";
   };
 
-  nativeBuildInputs = [ cmake ];
-  buildInputs = [
-    soapysdr
-    avahi
-  ];
-
   patches = [
     (fetchpatch {
       url = "https://github.com/pothosware/SoapyRemote/commit/40c3ef9053b63885b7444ce7e9ef00d2c7964c9d.patch";
@@ -32,6 +26,12 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [
+    soapysdr
+    avahi
+  ];
+
   cmakeFlags = [ "-DSoapySDR_DIR=${soapysdr}/share/cmake/SoapySDR/" ];
 
   env.NIX_CFLAGS_COMPILE = toString (
