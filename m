From: "dudeami0" <dudeami0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] odic-agent: 5.3.2 -> 5.3.3; Fix insecure dependencies
Date: Sun, 03 Aug 2025 03:06:52 +0000
Message-ID: <430521.patch.7bc5180e4d63@nixpkgs.nixlore.dev>
In-Reply-To: <430521@nixpkgs.nixlore.dev>
References: <430521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430521/commits/7bc5180e4d63b2fde1cf9ba166f2181d33fc757d
X-GitHub-Login: dudeami0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oi/oidc-agent/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/oi/oidc-agent/package.nix b/pkgs/by-name/oi/oidc-agent/package.nix
index 6d5ab0b030fa..332feb9dc1e4 100644
--- a/pkgs/by-name/oi/oidc-agent/package.nix
+++ b/pkgs/by-name/oi/oidc-agent/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   curl,
-  webkitgtk_4_0,
+  webkitgtk_4_1,
   libmicrohttpd,
   libsecret,
   qrencode,
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation rec {
   pname = "oidc-agent";
-  version = "5.3.2";
+  version = "5.3.3";
 
   src = fetchFromGitHub {
     owner = "indigo-dc";
     repo = "oidc-agent";
     rev = "v${version}";
-    hash = "sha256-G2E6/mMP8d9s6JsIlFwMQ8sm4FCF8Gm8OqrsTPjPUrA=";
+    hash = "sha256-PV1aswfvEMtsgHWKfdtIo/BV+MHKKdul2vjFdyoT2Ic=";
   };
 
   nativeBuildInputs = [
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     curl
-    webkitgtk_4_0
+    webkitgtk_4_1
     libmicrohttpd
     libsecret
     qrencode
@@ -45,6 +45,7 @@ stdenv.mkDerivation rec {
     "BIN_PATH=$(out)"
     "PROMPT_BIN_PATH=$(out)"
     "LIB_PATH=$(out)/lib"
+    "WEBKITGTK=webkit2gtk-4.1"
   ];
 
   installTargets = [
@@ -56,7 +57,7 @@ stdenv.mkDerivation rec {
   postFixup = ''
     # Override with patched binary to be used by help2man
     cp -r $out/bin/* bin
-    make install_man PREFIX=$out MAN_PATH=$out/share/man PROMPT_MAN_PATH=$out/share/man
+    make install_man PREFIX=$out MAN_PATH=$out/share/man PROMPT_MAN_PATH=$out/share/man WEBKITGTK=webkit2gtk-4.1
   '';
 
   passthru.updateScript = nix-update-script { };
@@ -68,3 +69,4 @@ stdenv.mkDerivation rec {
     license = licenses.mit;
   };
 }
+
