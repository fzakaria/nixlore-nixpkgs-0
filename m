From: "loner" <2788892716@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/55] spotifast: use cacert setup hook
Date: Mon, 02 Nov 2026 06:20:04 +0000
Message-ID: <582104.patch.70083ef2af16@nixpkgs.nixlore.dev>
In-Reply-To: <582104@nixpkgs.nixlore.dev>
References: <582104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582104/commits/70083ef2af165e60ba5f1d0c90b3be82d84aaf08
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spotifast/package.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/by-name/sp/spotifast/package.nix b/pkgs/by-name/sp/spotifast/package.nix
index 65c3d42b08c7..544414426da3 100644
--- a/pkgs/by-name/sp/spotifast/package.nix
+++ b/pkgs/by-name/sp/spotifast/package.nix
@@ -59,11 +59,6 @@ rustPlatform.buildRustPackage rec {
       '.define("CMAKE_INSTALL_LIBDIR", "lib").define("BUILD_SHARED_LIBS", build_shared_libs)'
   '';
 
-  # The proxy test needs a valid CA bundle.
-  preCheck = ''
-    export SSL_CERT_FILE="${cacert}/etc/ssl/certs/ca-bundle.crt"
-  '';
-
   nativeBuildInputs = [
     pkg-config
     cmake
@@ -75,7 +70,7 @@ rustPlatform.buildRustPackage rec {
     icnsify
   ];
 
-  nativeCheckInputs = lib.optionals stdenv.hostPlatform.isLinux [ dbus ];
+  nativeCheckInputs = [ cacert ] ++ lib.optionals stdenv.hostPlatform.isLinux [ dbus ];
 
   buildInputs =
     lib.optionals stdenv.hostPlatform.isLinux [
