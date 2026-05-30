From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] s3fs: 1.95 -> 1.97
Date: Sat, 30 May 2026 08:01:31 +0000
Message-ID: <525866.patch.c764eead0233@nixpkgs.nixlore.dev>
In-Reply-To: <525866@nixpkgs.nixlore.dev>
References: <525866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525866/commits/c764eead0233a4c367b01640ca249d6329a87906
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/s3/s3fs/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/s3/s3fs/package.nix b/pkgs/by-name/s3/s3fs/package.nix
index 90efb7f25982..5c3ed6939c30 100644
--- a/pkgs/by-name/s3/s3fs/package.nix
+++ b/pkgs/by-name/s3/s3fs/package.nix
@@ -7,25 +7,26 @@
   curl,
   openssl,
   libxml2,
-  fuse,
+  macfuse-stubs,
+  fuse3,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "s3fs-fuse";
-  version = "1.95";
+  version = "1.97";
 
   src = fetchFromGitHub {
     owner = "s3fs-fuse";
     repo = "s3fs-fuse";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-wHszw3S+fuZRwTvJy+FkxQTR2BAvr8H924Wd4/C5heE=";
+    hash = "sha256-iggSIrmxnhINdzJm60yTWkmDwUWJRNNVqwHGd2Lb7lw=";
   };
 
   buildInputs = [
     curl
     openssl
     libxml2
-    fuse
+    (if stdenv.hostPlatform.isDarwin then macfuse-stubs else fuse3)
   ];
   nativeBuildInputs = [
     autoreconfHook
