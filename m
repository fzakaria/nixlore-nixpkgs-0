From: "Xinyang Li" <lixinyang411@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] oidc-agent: Upgrade to webkitgtk_4_1
Date: Sat, 11 Oct 2025 16:19:10 +0000
Message-ID: <451045.patch.73d9fdf825b1@nixpkgs.nixlore.dev>
In-Reply-To: <451045@nixpkgs.nixlore.dev>
References: <451045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451045/commits/73d9fdf825b1abfbf2b1c8b9d61c678652fd0682
X-GitHub-Login: xinyangli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: dudeami0 <dudeami0@gmail.com>
---
 pkgs/by-name/oi/oidc-agent/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/oi/oidc-agent/package.nix b/pkgs/by-name/oi/oidc-agent/package.nix
index 6675f55aa26d..8646bd831025 100644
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
