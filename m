From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bstone: 1.2.16 -> 1.3.2
Date: Tue, 30 Dec 2025 23:24:13 +0000
Message-ID: <475437.patch.d0d2e89c6ec8@nixpkgs.nixlore.dev>
In-Reply-To: <475437@nixpkgs.nixlore.dev>
References: <475437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475437/commits/d0d2e89c6ec88f72824f4e3d385007cd52fe1095
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bs/bstone/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bs/bstone/package.nix b/pkgs/by-name/bs/bstone/package.nix
index d49537671f82..2cdf9bf99d5b 100644
--- a/pkgs/by-name/bs/bstone/package.nix
+++ b/pkgs/by-name/bs/bstone/package.nix
@@ -3,32 +3,39 @@
   stdenv,
   fetchFromGitHub,
   cmake,
+  makeWrapper,
   sdl2-compat,
+  vulkan-loader,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bstone";
-  version = "1.2.16";
+  version = "1.3.2";
 
   src = fetchFromGitHub {
     owner = "bibendovsky";
     repo = "bstone";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6BNIMBbLBcQoVx5lnUz14viAvBcFjoZLY8c30EgcvKQ=";
+    hash = "sha256-D0f4DmVv2Bo3cwCUuo3LsXNWFR16rirpvSnAS2C6YEY=";
   };
 
   nativeBuildInputs = [
     cmake
+    makeWrapper
   ];
 
   buildInputs = [
     sdl2-compat
+    vulkan-loader
   ];
 
   postInstall = ''
     mkdir -p $out/{bin,share/bibendovsky/bstone}
     mv $out/bstone $out/bin
     mv $out/*.txt $out/share/bibendovsky/bstone
+
+    wrapProgram $out/bin/bstone \
+      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ vulkan-loader ]}
   '';
 
   meta = {
