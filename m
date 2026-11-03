From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openssl: avoid rebuild for `stdenv.targetPlatform.libc = "picolibc"`
Date: Tue, 03 Nov 2026 06:33:09 +0000
Message-ID: <582560.patch.89aa9c4ad6d9@nixpkgs.nixlore.dev>
In-Reply-To: <582560@nixpkgs.nixlore.dev>
References: <582560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582560/commits/89aa9c4ad6d963518185dec8f1ef3159a33af0d7
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/openssl/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index e2a921322408..27053853bdbe 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -114,9 +114,6 @@ let
         !stdenv.hostPlatform.isDarwin
         && !stdenv.hostPlatform.isAndroid
         && !(stdenv.hostPlatform.useLLVM or false)
-        # Avoids eager evaluation on isGNU up the chain since Meson uses Python
-        # which uses OpenSSL
-        && stdenv.targetPlatform.libc != "picolibc"
         && stdenv.cc.isGNU;
 
       nativeBuildInputs =
