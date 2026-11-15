From: =?utf-8?q?Linnea_Gr=C3=A4f?= <nea@nea.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qmasterpassword{,-wayland}: fix broken char literals
Date: Sun, 15 Nov 2026 13:02:52 +0000
Message-ID: <588590.patch.681410e2f533@nixpkgs.nixlore.dev>
In-Reply-To: <588590@nixpkgs.nixlore.dev>
References: <588590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588590/commits/681410e2f533a5e6387c9df6978f95fb02350b95
X-GitHub-Login: lineargraph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: teutat3s <teutates@mailbox.org>
---
 pkgs/by-name/qm/qmasterpassword/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/qm/qmasterpassword/package.nix b/pkgs/by-name/qm/qmasterpassword/package.nix
index 0686748a4eab..b28b6a0b2cef 100644
--- a/pkgs/by-name/qm/qmasterpassword/package.nix
+++ b/pkgs/by-name/qm/qmasterpassword/package.nix
@@ -1,4 +1,5 @@
 {
+  fetchpatch,
   lib,
   stdenv,
   fetchFromGitHub,
@@ -24,6 +25,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-kNVdE42JFzl6HO84b793gseMhcDyiGzQCmhh6zh2epc=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "fix-identicon-with-c++20.patch";
+      url = "https://github.com/bkueng/qMasterPassword/commit/2b222bc2dba70b3f77e8cd8b4862f47ac170e2b6.patch";
+      hash = "sha256-HnDtMyDoYOsxtvXhq42uZfm+hhr+G4FCGy1m+SYui7U=";
+    })
+  ];
+
   buildInputs = [
     qt6.qtbase
     qt6.qtwayland
