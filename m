From: "Quinn Edenfield" <quinn@qeden.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libkrun-efi: symlink libkrun-efi.dylib -> libkrun.dylib in output
Date: Thu, 26 Mar 2026 05:52:05 +0000
Message-ID: <503607.patch.065b2caa5d05@nixpkgs.nixlore.dev>
In-Reply-To: <503607@nixpkgs.nixlore.dev>
References: <503607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503607/commits/065b2caa5d052c9d71ebc7459579a2d8bc993673
X-GitHub-Login: quinneden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes an issue when building `krunkit-1.2.1` where `ld` cannot find the lib
for `-lkrun`.
---
 pkgs/by-name/li/libkrun-efi/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/li/libkrun-efi/package.nix b/pkgs/by-name/li/libkrun-efi/package.nix
index 4dd223a7ef52..02e054af2edc 100644
--- a/pkgs/by-name/li/libkrun-efi/package.nix
+++ b/pkgs/by-name/li/libkrun-efi/package.nix
@@ -128,6 +128,10 @@ stdenv.mkDerivation (finalAttrs: {
     cp ${initBinary}/init init/init
   '';
 
+  postInstall = ''
+    ln -s $out/lib/libkrun-efi.dylib $out/lib/libkrun.dylib
+  '';
+
   passthru = {
     tests.withoutGpu = libkrun-efi.override { withGpu = false; };
     updateScript = nix-update-script { };
