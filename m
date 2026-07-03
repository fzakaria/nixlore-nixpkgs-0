From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uvwasi: add support for static-only builds
Date: Fri, 03 Jul 2026 19:33:11 +0000
Message-ID: <538196.patch.17e6e533cc76@nixpkgs.nixlore.dev>
In-Reply-To: <538196@nixpkgs.nixlore.dev>
References: <538196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538196/commits/17e6e533cc76bc80c9d502c02180f11598283483
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uv/uvwasi/package.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/by-name/uv/uvwasi/package.nix b/pkgs/by-name/uv/uvwasi/package.nix
index 8d48132e945e..5194fdc7ab07 100644
--- a/pkgs/by-name/uv/uvwasi/package.nix
+++ b/pkgs/by-name/uv/uvwasi/package.nix
@@ -8,6 +8,7 @@
   stdenv,
   testers,
   validatePkgConfig,
+  static ? stdenv.hostPlatform.isStatic, # generates static libraries *only*
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -21,6 +22,20 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-+vz/qTMRRDHV1VE4nny9vYYtarZHk1xoM4EZiah3jnY=";
   };
 
+  patches = [
+    # FIXME: remove when included in a release
+    (fetchpatch2 {
+      url = "https://github.com/nodejs/uvwasi/commit/0820128569533c855d60c0f6382acbb14aa62ad2.patch?full_index=1";
+      hash = "sha256-psjivoarqisOuCdVJAWuFH0aITzwb/obmal3ewVXvG4=";
+    })
+  ];
+  postPatch = lib.optionalString static ''
+    substituteInPlace CMakeLists.txt --replace-fail 'TARGETS uvwasi_a uvwasi' 'TARGETS uvwasi_a'
+  '';
+  cmakeFlags = [
+    (lib.cmakeBool "UVWASI_BUILD_SHARED" (!static))
+  ];
+
   outputs = [
     "out"
   ];
