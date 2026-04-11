From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] opn2bankeditor: Add passthru.updateScript
Date: Sat, 11 Apr 2026 16:26:56 +0000
Message-ID: <509024.patch.1d33cfb8e3c5@nixpkgs.nixlore.dev>
In-Reply-To: <509024@nixpkgs.nixlore.dev>
References: <509024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509024/commits/1d33cfb8e3c5775508bc45abfc3c3d0990250bda
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opn2bankeditor/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/op/opn2bankeditor/package.nix b/pkgs/by-name/op/opn2bankeditor/package.nix
index 7b2e6e84e82b..109e12adc6cf 100644
--- a/pkgs/by-name/op/opn2bankeditor/package.nix
+++ b/pkgs/by-name/op/opn2bankeditor/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
+  unstableGitUpdater,
   dos2unix,
   cmake,
   pkg-config,
@@ -58,6 +59,10 @@ stdenv.mkDerivation (finalAttrs: {
     ln -s "$out/Applications/OPN2 Bank Editor.app/Contents/MacOS/OPN2 Bank Editor" $out/bin/opn2_bank_editor
   '';
 
+  passthru.updateScript = unstableGitUpdater {
+    tagPrefix = "v";
+  };
+
   meta = {
     mainProgram = "opn2_bank_editor";
     description = "Small cross-platform editor of the OPN2 FM banks of different formats";
