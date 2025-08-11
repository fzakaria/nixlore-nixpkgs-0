From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libmypaint: fix build by pre-loading autotools tool resolution
Date: Mon, 11 Aug 2025 11:24:54 +0000
Message-ID: <432779.patch.e8455cf6a747@nixpkgs.nixlore.dev>
In-Reply-To: <432779@nixpkgs.nixlore.dev>
References: <432779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432779/commits/e8455cf6a74702b3135edd68a8a2715cb3f1a5a0
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libmypaint/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libmypaint/package.nix b/pkgs/by-name/li/libmypaint/package.nix
index 6b20366a57d8..1ccc5c2087a8 100644
--- a/pkgs/by-name/li/libmypaint/package.nix
+++ b/pkgs/by-name/li/libmypaint/package.nix
@@ -56,7 +56,15 @@ stdenv.mkDerivation rec {
 
   doCheck = true;
 
-  preConfigure = "./autogen.sh";
+  # don't rely on rigid autotools versions, instead preload whatever is in $PATH in the build environment.
+  # libmypaint 1.6.1 only officially supports autotools up to 1.16,
+  # 2.0.0 alphas support up to autotools 1.17.
+  # However, we are now on autotools 1.18, so this would otherwise break.
+  preConfigure = ''
+    export AUTOMAKE=automake
+    export ACLOCAL=aclocal
+    ./autogen.sh
+  '';
 
   meta = with lib; {
     homepage = "http://mypaint.org/";
