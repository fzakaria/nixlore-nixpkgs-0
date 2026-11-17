From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openh264: run tests, modernize
Date: Tue, 17 Nov 2026 04:23:16 +0000
Message-ID: <589315.patch.50adcc0bdc46@nixpkgs.nixlore.dev>
In-Reply-To: <589315@nixpkgs.nixlore.dev>
References: <589315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589315/commits/50adcc0bdc460fd92d7390b19ef42cf0bedd1c91
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openh264/package.nix | 21 +++++++++++++--------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/op/openh264/package.nix b/pkgs/by-name/op/openh264/package.nix
index 9663a78a3e3b..1eb342449840 100644
--- a/pkgs/by-name/op/openh264/package.nix
+++ b/pkgs/by-name/op/openh264/package.nix
@@ -8,6 +8,7 @@
   pkg-config,
   stdenv,
   windows,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -17,7 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "cisco";
     repo = "openh264";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-Elcd//UfC928mFXBwYN3L/+XegZ5aXoa/he/2Qw7YaQ=";
   };
 
@@ -33,21 +34,25 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
   ];
 
-  buildInputs = [
-    gtest
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isWindows [
-    windows.pthreads
-  ];
+  buildInputs = lib.optionals stdenv.hostPlatform.isWindows [ windows.pthreads ];
+
+  mesonFlags = [ (lib.mesonEnable "tests" finalAttrs.finalPackage.doCheck) ];
+
+  doCheck = true;
+  checkInputs = [ gtest ];
 
   strictDeps = true;
+  __structuredAttrs = true;
+
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
 
   meta = {
     homepage = "https://www.openh264.org";
     description = "Codec library which supports H.264 encoding and decoding";
-    changelog = "https://github.com/cisco/openh264/releases/tag/${finalAttrs.src.rev}";
+    changelog = "https://github.com/cisco/openh264/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.bsd2;
     maintainers = [ ];
+    pkgConfigModules = [ "openh264" ];
     # See meson.build
     platforms =
       lib.platforms.windows
