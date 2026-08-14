From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] globalplatform: 2.4.2 -> 3.0.0
Date: Fri, 14 Aug 2026 19:35:17 +0000
Message-ID: <552739.patch.87f880bbc5a3@nixpkgs.nixlore.dev>
In-Reply-To: <552739@nixpkgs.nixlore.dev>
References: <552739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552739/commits/87f880bbc5a393b4e8ecc6a8e8b8f4fd639fceb7
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove now obsolete preCheck (to fix build).
---
 pkgs/by-name/gl/globalplatform/package.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/gl/globalplatform/package.nix b/pkgs/by-name/gl/globalplatform/package.nix
index a175bf533969..b78a9e58c043 100644
--- a/pkgs/by-name/gl/globalplatform/package.nix
+++ b/pkgs/by-name/gl/globalplatform/package.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "globalplatform";
-  version = "2.4.2";
+  version = "3.0.0";
 
   src = fetchFromGitHub {
     owner = "kaoh";
     repo = "globalplatform";
     tag = finalAttrs.version;
-    sha256 = "sha256-ikhncinibeQjcpYstduYhWS/bvwRah6+wrWF9kutSOI=";
+    sha256 = "sha256-ZnPu94q4wye9uH8A7N13Q5kt9M5sJjTEHpeveVUpLzc=";
   };
 
   nativeBuildInputs = [
@@ -50,11 +50,6 @@ stdenv.mkDerivation (finalAttrs: {
     cmocka
   ];
 
-  preCheck = ''
-    cp "$src/gpshell/helloworld.cap" globalplatform/src
-    cp "$src/globalplatform/src/rsa_pub_key_test.pem" globalplatform/src
-  '';
-
   # libglobalplatform.so uses dlopen() to load specified connection plugins at runtime.
   # Currently, libgppcscconnectionplugin.so is the only plugin included.
   # The user has to specify custom plugin locations by setting LD_LIBRARY_PATH.
