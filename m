From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] intel-ipsec-mb: fix sourceRoot
Date: Tue, 25 Nov 2025 10:52:39 +0000
Message-ID: <464888.patch.019ebb771b15@nixpkgs.nixlore.dev>
In-Reply-To: <464888@nixpkgs.nixlore.dev>
References: <464888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464888/commits/019ebb771b1574eaa96216c04d3b7ac26dcd3f4f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/intel-ipsec-mb/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/in/intel-ipsec-mb/package.nix b/pkgs/by-name/in/intel-ipsec-mb/package.nix
index b7a503daca89..0b713d3a0f48 100644
--- a/pkgs/by-name/in/intel-ipsec-mb/package.nix
+++ b/pkgs/by-name/in/intel-ipsec-mb/package.nix
@@ -5,18 +5,18 @@
   nasm,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "intel-ipsec-mb";
   version = "2.0.1";
 
   src = fetchFromGitHub {
     owner = "intel";
     repo = "intel-ipsec-mb";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-k/NoPMKbiWZ25tdomsPpv2gfhQuBHxzX6KRT1UY88Ko=";
   };
 
-  sourceRoot = "source/lib";
+  sourceRoot = "${finalAttrs.src.name}/lib";
 
   nativeBuildInputs = [ nasm ];
 
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
     "NOLDCONFIG=y"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Intel Multi-Buffer Crypto for IPsec Library";
     longDescription = ''
       Intel Multi-Buffer Crypto for IPsec Library provides software crypto
@@ -34,8 +34,8 @@ stdenv.mkDerivation rec {
       and MPEG DRM.
     '';
     homepage = "https://github.com/intel/intel-ipsec-mb";
-    license = licenses.bsd3;
+    license = lib.licenses.bsd3;
     platforms = [ "x86_64-linux" ];
     maintainers = [ ];
   };
-}
+})
