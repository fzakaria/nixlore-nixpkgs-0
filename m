From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] microsoft-edge: symlink /bin/microsoft-edge to /bin/microsoft-edge-stable
Date: Mon, 02 Mar 2026 16:07:44 +0000
Message-ID: <495878.patch.41f491408ae4@nixpkgs.nixlore.dev>
In-Reply-To: <495878@nixpkgs.nixlore.dev>
References: <495878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495878/commits/41f491408ae42a2e3aa82f148abbd7cd00741a06
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 815a78518bf7228fde9bcf6ba19eb1ec4de93ab8)
---
 pkgs/by-name/mi/microsoft-edge/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/mi/microsoft-edge/package.nix b/pkgs/by-name/mi/microsoft-edge/package.nix
index 5d687f5a80c9..3a7a88681041 100644
--- a/pkgs/by-name/mi/microsoft-edge/package.nix
+++ b/pkgs/by-name/mi/microsoft-edge/package.nix
@@ -95,6 +95,9 @@
   makeFontsConf,
   noto-fonts-cjk-sans,
   noto-fonts-cjk-serif,
+
+  # Create a symlink at $out/bin/microsoft-edge-stable
+  withSymlink ? true,
 }:
 let
   opusWithCustomModes = libopus.override { withCustomModes = true; };
@@ -269,6 +272,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       patchelf --set-interpreter ${bintools.dynamicLinker} $elf
     done
 
+    ${lib.optionalString withSymlink ''
+      ln -s $out/bin/microsoft-edge $out/bin/microsoft-edge-stable
+    ''}
+
     runHook postInstall
   '';
 
