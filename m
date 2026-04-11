From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] opl3bankeditor: Add passthru.updateScript
Date: Sat, 11 Apr 2026 16:08:37 +0000
Message-ID: <509013.patch.df5f6806da64@nixpkgs.nixlore.dev>
In-Reply-To: <509013@nixpkgs.nixlore.dev>
References: <509013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509013/commits/df5f6806da646d47750ff607f698e33a74715a04
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opl3bankeditor/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/op/opl3bankeditor/package.nix b/pkgs/by-name/op/opl3bankeditor/package.nix
index 52f3f6372e9d..ac00ee335ffc 100644
--- a/pkgs/by-name/op/opl3bankeditor/package.nix
+++ b/pkgs/by-name/op/opl3bankeditor/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
+  unstableGitUpdater,
   dos2unix,
   cmake,
   pkg-config,
@@ -58,6 +59,10 @@ stdenv.mkDerivation (finalAttrs: {
     ln -s "$out/Applications/OPL3 Bank Editor.app/Contents/MacOS/OPL3 Bank Editor" $out/bin/opl3_bank_editor
   '';
 
+  passthru.updateScript = unstableGitUpdater {
+    tagPrefix = "v";
+  };
+
   meta = {
     mainProgram = "opl3_bank_editor";
     description = "Small cross-platform editor of the OPL3 FM banks of different formats";
