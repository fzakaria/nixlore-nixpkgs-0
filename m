From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libnet: move library to $out
Date: Tue, 09 Dec 2025 16:31:45 +0000
Message-ID: <469339.patch.e9d6223ec5db@nixpkgs.nixlore.dev>
In-Reply-To: <469339@nixpkgs.nixlore.dev>
References: <469339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469339/commits/e9d6223ec5dba5c651daee589af29cdf133bbcd7
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libnet/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libnet/package.nix b/pkgs/by-name/li/libnet/package.nix
index c6d9ba2a8929..a152d0823744 100644
--- a/pkgs/by-name/li/libnet/package.nix
+++ b/pkgs/by-name/li/libnet/package.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
 
   outputs = [
     "out"
-    "lib"
+    "dev"
   ];
 
   nativeBuildInputs = [
@@ -39,6 +39,10 @@ stdenv.mkDerivation rec {
 
   preConfigure = "./autogen.sh";
 
+  preFixup = ''
+    moveToOutput bin/libnet-config "$dev"
+  '';
+
   meta = with lib; {
     homepage = "https://github.com/sam-github/libnet";
     description = "Portable framework for low-level network packet construction";
