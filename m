From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uvwasi: fix pkg-config integration
Date: Fri, 16 Oct 2026 21:46:43 +0000
Message-ID: <575002.patch.4355ec72805b@nixpkgs.nixlore.dev>
In-Reply-To: <575002@nixpkgs.nixlore.dev>
References: <575002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575002/commits/4355ec72805b8b4436cddcf229345a87fb804678
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uv/uvwasi/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/uv/uvwasi/package.nix b/pkgs/by-name/uv/uvwasi/package.nix
index c3b85b5c8308..8a215220159a 100644
--- a/pkgs/by-name/uv/uvwasi/package.nix
+++ b/pkgs/by-name/uv/uvwasi/package.nix
@@ -31,6 +31,10 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://github.com/nodejs/uvwasi/commit/0820128569533c855d60c0f6382acbb14aa62ad2.patch?full_index=1";
       hash = "sha256-psjivoarqisOuCdVJAWuFH0aITzwb/obmal3ewVXvG4=";
     })
+    (fetchpatch2 {
+      url = "https://github.com/nodejs/uvwasi/commit/fe602a6911207efd8dcfc070a752bcf76813c978.patch?full_index=1";
+      hash = "sha256-MyFvRuEhcqZR+Bz2pY9vani8U1iyQrDeni2kKKnJGEI=";
+    })
   ];
   postPatch = lib.optionalString static ''
     substituteInPlace CMakeLists.txt --replace-fail 'TARGETS uvwasi_a uvwasi' 'TARGETS uvwasi_a'
@@ -48,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
     validatePkgConfig
   ];
-  buildInputs = [
+  propagatedBuildInputs = [
     libuv
   ];
 
