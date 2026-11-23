From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fastpbkdf2: enable strictDeps, enable structuredAttrs, use tag
Date: Mon, 23 Nov 2026 16:15:44 +0000
Message-ID: <592177.patch.5adbd9be37e0@nixpkgs.nixlore.dev>
In-Reply-To: <592177@nixpkgs.nixlore.dev>
References: <592177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592177/commits/5adbd9be37e0f4ab696c520f068de8aea9c2fe7d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fastpbkdf2/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fa/fastpbkdf2/package.nix b/pkgs/by-name/fa/fastpbkdf2/package.nix
index c940c201395d..c97a25a4661a 100644
--- a/pkgs/by-name/fa/fastpbkdf2/package.nix
+++ b/pkgs/by-name/fa/fastpbkdf2/package.nix
@@ -12,15 +12,17 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "ctz";
     repo = "fastpbkdf2";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     sha256 = "09ax0h4ik3vhvp3s98lic93l3g9f4v1jkr5k6z4g1lvm7s3lrha2";
   };
 
   buildInputs = [ openssl ];
 
-  preBuild = ''
-    makeFlagsArray=(CFLAGS="-std=c99 -O3 -g")
-  '';
+  strictDeps = true;
+
+  makeFlags = [
+    "CFLAGS=-std=c99 -O3 -g"
+  ];
 
   installPhase = ''
     mkdir -p $out/{lib,include/fastpbkdf2}
@@ -28,6 +30,8 @@ stdenv.mkDerivation (finalAttrs: {
     cp fastpbkdf2.h $out/include/fastpbkdf2
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Fast PBKDF2-HMAC-{SHA1,SHA256,SHA512} implementation in C";
     homepage = "https://github.com/ctz/fastpbkdf2";
