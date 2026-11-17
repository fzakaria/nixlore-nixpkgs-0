From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openh264: 2.6.0 -> 2.7.0
Date: Tue, 17 Nov 2026 04:23:15 +0000
Message-ID: <589315.patch.44bbe467aa21@nixpkgs.nixlore.dev>
In-Reply-To: <589315@nixpkgs.nixlore.dev>
References: <589315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589315/commits/44bbe467aa214ec1d1bb8fd88f8aed1ead6dda88
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/cisco/openh264/releases/tag/v2.7.0
diff: https://github.com/cisco/openh264/compare/v2.6.0...v2.7.0
---
 pkgs/by-name/op/openh264/package.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/op/openh264/package.nix b/pkgs/by-name/op/openh264/package.nix
index 4c2d79ec60f2..9663a78a3e3b 100644
--- a/pkgs/by-name/op/openh264/package.nix
+++ b/pkgs/by-name/op/openh264/package.nix
@@ -1,7 +1,6 @@
 {
   lib,
   fetchFromGitHub,
-  fetchpatch,
   gtest,
   meson,
   nasm,
@@ -13,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "openh264";
-  version = "2.6.0";
+  version = "2.7.0";
 
   src = fetchFromGitHub {
     owner = "cisco";
     repo = "openh264";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-tf0lnxATCkoq+xRti6gK6J47HwioAYWnpEsLGSA5Xdg=";
+    hash = "sha256-Elcd//UfC928mFXBwYN3L/+XegZ5aXoa/he/2Qw7YaQ=";
   };
 
   outputs = [
@@ -27,15 +26,6 @@ stdenv.mkDerivation (finalAttrs: {
     "dev"
   ];
 
-  patches = [
-    # https://github.com/cisco/openh264/pull/3867
-    (fetchpatch {
-      name = "freebsd-configure.patch";
-      url = "https://github.com/cisco/openh264/commit/ea8a1ad5791ee5c4e2ecf459aec235128d69b35b.patch";
-      hash = "sha256-pJvh9eRxFZQ+ob4WPu/x+jr1CCpgnug1uBViLfAtBDg=";
-    })
-  ];
-
   nativeBuildInputs = [
     meson
     nasm
