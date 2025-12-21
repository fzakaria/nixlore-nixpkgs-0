From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libusbsio: 2.1.11 -> 2.2.0
Date: Sun, 21 Dec 2025 16:10:05 +0000
Message-ID: <472993.patch.d34903776f78@nixpkgs.nixlore.dev>
In-Reply-To: <472993@nixpkgs.nixlore.dev>
References: <472993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472993/commits/d34903776f78a9a587b56dd3c75e2230d8b06688
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libusbsio/package.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libusbsio/package.nix b/pkgs/by-name/li/libusbsio/package.nix
index f4b15d5c413b..d65dd953b67c 100644
--- a/pkgs/by-name/li/libusbsio/package.nix
+++ b/pkgs/by-name/li/libusbsio/package.nix
@@ -6,17 +6,23 @@
   fixDarwinDylibNames,
   libusb1,
   systemdMinimal,
+  unzip,
 }:
 
 stdenv.mkDerivation rec {
   pname = "libusbsio";
-  version = "2.1.11";
+  version = "2.2.0";
 
   src = fetchzip {
-    url = "https://www.nxp.com/downloads/en/libraries/libusbsio-${version}-src.zip";
-    sha256 = "sha256-qgoeaGWTWdTk5XpJwoauckEQlqB9lp5x2+TN09vQttI=";
+    url = "https://www.nxp.com/downloads/en/libraries/libusbsio-Host-library.zip";
+    hash = "sha256-D92jOXLd4OKvOTPXhK7H2kubjSwYMkyQcIi5muorLD8=";
   };
 
+  postUnpack = ''
+    unzip "source/libusbsio-${version}-src.zip"
+    sourceRoot=libusbsio-${version}-src
+  '';
+
   postPatch = ''
     rm -r bin/*
   '';
@@ -28,6 +34,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     pkg-config
+    unzip
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     fixDarwinDylibNames
