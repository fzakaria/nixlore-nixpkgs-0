From: "Morgan Helton" <mhelton@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lima: use pkill from nixpkgs
Date: Wed, 05 Nov 2025 20:57:50 +0000
Message-ID: <458941.patch.a9b8ff8c8cae@nixpkgs.nixlore.dev>
In-Reply-To: <458941@nixpkgs.nixlore.dev>
References: <458941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458941/commits/a9b8ff8c8cae79f4f849840895a85b9f7af55545
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lima/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/li/lima/package.nix b/pkgs/by-name/li/lima/package.nix
index 377a20665201..f4231043c34f 100644
--- a/pkgs/by-name/li/lima/package.nix
+++ b/pkgs/by-name/li/lima/package.nix
@@ -4,6 +4,7 @@
   buildGoModule,
   callPackage,
   installShellFiles,
+  procps,
   qemu,
   darwin,
   makeWrapper,
@@ -40,6 +41,11 @@ buildGoModule (finalAttrs: {
     substituteInPlace Makefile \
       --replace-fail 'codesign -f -v --entitlements vz.entitlements -s -' 'codesign -f --entitlements vz.entitlements -s -' \
       --replace-fail 'rm -rf _output vendor' 'rm -rf _output'
+  ''
+  # fixed upstream, remove when version >=2.0.0
+  + lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
+    substituteInPlace pkg/networks/usernet/recoincile.go \
+      --replace-fail '/usr/bin/pkill' '${lib.getExe' procps "pkill"}'
   '';
 
   # It attaches entitlements with codesign and strip removes those,
