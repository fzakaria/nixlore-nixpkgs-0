From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ps2patchelf: rename pname, modernize
Date: Thu, 26 Nov 2026 18:43:36 +0000
Message-ID: <593761.patch.20afc049e640@nixpkgs.nixlore.dev>
In-Reply-To: <593761@nixpkgs.nixlore.dev>
References: <593761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593761/commits/20afc049e640ab3523b2dfecd6268f58240c494a
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ps/ps2patchelf/package.nix | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ps/ps2patchelf/package.nix b/pkgs/by-name/ps/ps2patchelf/package.nix
index c30e60bb4afe..b4f8d179cbfa 100644
--- a/pkgs/by-name/ps/ps2patchelf/package.nix
+++ b/pkgs/by-name/ps/ps2patchelf/package.nix
@@ -1,21 +1,25 @@
 {
+  lib,
   fetchFromGitHub,
   buildDotnetModule,
   dotnetCorePackages,
-  lib,
+  nix-update-script,
 }:
 
-buildDotnetModule rec {
+buildDotnetModule (finalAttrs: {
+  pname = "ps2patchelf";
   version = "1.0.0";
-  pname = "PS2PatchElf";
 
   src = fetchFromGitHub {
     owner = "CaptainSwag101";
     repo = "PS2PatchElf";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-iQL3tT71UOEFIYBdf9BNLUM4++Fm9qEhr77NkMCZdrU=";
   };
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   patches = [
     ./patches/fix_arg_check.patch
   ];
@@ -32,11 +36,14 @@ buildDotnetModule rec {
 
   projectFile = "PS2PatchElf/PS2PatchElf.csproj";
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     homepage = "https://github.com/CaptainSwag101/PS2PatchElf/";
+    changelog = "https://github.com/CaptainSwag101/PS2PatchElf/releases/tag/${finalAttrs.src.tag}";
     description = "Very basic tool for converting PCSX2 .pnach cheats to game executable patches";
     maintainers = [ lib.maintainers.gigahawk ];
     mainProgram = "PS2PatchElf";
     license = lib.licenses.gpl3Only;
   };
-}
+})
