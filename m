From: "n3tshift" <254145391+n3tshift@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Compile and install gnome-ssh-askpass3.
Date: Tue, 13 Jan 2026 19:17:07 +0000
Message-ID: <479786.patch.86ddd1a5e9ab@nixpkgs.nixlore.dev>
In-Reply-To: <479786@nixpkgs.nixlore.dev>
References: <479786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479786/commits/86ddd1a5e9ab45822e7ba15f0bd08ea7725c910c
X-GitHub-Login: n3tshift
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/openssh/common.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
index bafb82fa5090..c07e51edaf4c 100644
--- a/pkgs/tools/networking/openssh/common.nix
+++ b/pkgs/tools/networking/openssh/common.nix
@@ -46,6 +46,7 @@
   withLinuxMemlock ? (stdenv.hostPlatform.isLinux && !withPAM),
   linkOpenssl ? true,
   isNixos ? stdenv.hostPlatform.isLinux,
+  gtk3,
 }:
 
 # libaudit support requires Linux
@@ -124,6 +125,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     zlib
     libedit
+    gtk3
   ]
   ++ [ (if linkOpenssl then openssl else libxcrypt) ]
   ++ lib.optional withFIDO libfido2
@@ -247,6 +249,9 @@ stdenv.mkDerivation (finalAttrs: {
         --replace-fail /usr/local/lib/softhsm/libsofthsm2.so ${lib.getLib softhsm}/lib/softhsm/libsofthsm2.so
     ''
   );
+  postBuild = ''
+    make -C contrib gnome-ssh-askpass3
+  '';
   # integration tests hard to get working on darwin with its shaky
   # sandbox
   # t-exec tests fail on musl
@@ -263,6 +268,8 @@ stdenv.mkDerivation (finalAttrs: {
     ];
 
   postInstall = ''
+    mkdir -p $out/libexec
+    cp -a contrib/gnome-ssh-askpass3 $out/libexec/gtk-ssh-askpass
     # Install ssh-copy-id, it's very useful.
     cp contrib/ssh-copy-id $out/bin/
     chmod +x $out/bin/ssh-copy-id
