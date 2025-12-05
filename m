From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libqb: modernize
Date: Fri, 05 Dec 2025 13:30:33 +0000
Message-ID: <468102.patch.e765162566c4@nixpkgs.nixlore.dev>
In-Reply-To: <468102@nixpkgs.nixlore.dev>
References: <468102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468102/commits/e765162566c4e46ed81995812bf09daf1a226e20
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libqb/package.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/li/libqb/package.nix b/pkgs/by-name/li/libqb/package.nix
index 2e388b2c7e64..d4ff649c260f 100644
--- a/pkgs/by-name/li/libqb/package.nix
+++ b/pkgs/by-name/li/libqb/package.nix
@@ -8,14 +8,14 @@
   libxml2,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "libqb";
   version = "2.0.9";
 
   src = fetchFromGitHub {
     owner = "ClusterLabs";
     repo = "libqb";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-e3lXieKy3JqvuAIzXQjq6kDMfMmokXR/v3p4VQDIuOI=";
   };
 
@@ -26,14 +26,16 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ libxml2 ];
 
+  # Remove configure check for linker flag `--enable-new-dtags`, which fails
+  # on darwin. The flag is never used by the Makefile anyway.
   postPatch = ''
     sed -i '/# --enable-new-dtags:/,/esac/ d' configure.ac
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/clusterlabs/libqb";
     description = "Library providing high performance logging, tracing, ipc, and poll";
-    license = licenses.lgpl21Plus;
-    platforms = platforms.unix;
+    license = lib.licenses.lgpl21Plus;
+    platforms = lib.platforms.unix;
   };
-}
+})
