From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/18] libftdi: enable strictDeps and structuredAttrs
Date: Sun, 06 Dec 2026 15:12:46 +0000
Message-ID: <598343.patch.3be1b7f6e6cc@nixpkgs.nixlore.dev>
In-Reply-To: <598343@nixpkgs.nixlore.dev>
References: <598343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598343/commits/3be1b7f6e6cc87f2b0000326f749ead4c92fafa6
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libftdi/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/li/libftdi/package.nix b/pkgs/by-name/li/libftdi/package.nix
index f37b8394acc5..f8d73fbb4ff9 100644
--- a/pkgs/by-name/li/libftdi/package.nix
+++ b/pkgs/by-name/li/libftdi/package.nix
@@ -14,6 +14,9 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "13l39f6k6gff30hsgh0wa2z422g9pyl91rh8a8zz6f34k2sxaxii";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   buildInputs = [ libusb-compat-0_1 ];
 
   propagatedBuildInputs = [ libusb-compat-0_1 ];
@@ -39,6 +42,11 @@ stdenv.mkDerivation (finalAttrs: {
     done
   '';
 
+  # libftdi-config runs on the build platform
+  postFixup = ''
+    patchShebangs --build $out/bin/libftdi-config
+  '';
+
   meta = {
     description = "Library to talk to FTDI chips using libusb";
     homepage = "https://www.intra2net.com/en/developer/libftdi/";
