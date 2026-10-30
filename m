From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] keepassxc: split `doc` & `man` outputs
Date: Fri, 30 Oct 2026 20:09:43 +0000
Message-ID: <581116.patch.8be879002ab5@nixpkgs.nixlore.dev>
In-Reply-To: <581116@nixpkgs.nixlore.dev>
References: <581116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581116/commits/8be879002ab5c9fbf1faf677ead3bbcd6a3223f8
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keepassxc/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/ke/keepassxc/package.nix b/pkgs/by-name/ke/keepassxc/package.nix
index 709d0c0d8d87..119ea01d9c8d 100644
--- a/pkgs/by-name/ke/keepassxc/package.nix
+++ b/pkgs/by-name/ke/keepassxc/package.nix
@@ -48,6 +48,11 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   __structuredAttrs = true;
+  outputs = [
+    "out"
+    "doc"
+    "man"
+  ];
 
   env = lib.optionalAttrs stdenv.cc.isClang {
     NIX_CFLAGS_COMPILE = toString [
@@ -130,6 +135,11 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   postInstall = lib.concatLines [
+    ''
+      mkdir -p $doc/share/doc
+      mv $out/share/keepassxc/docs/ $doc/share/doc/keepassxc
+    ''
+
     (lib.optionalString stdenv.hostPlatform.isDarwin ''
       mkdir -p "$out/bin"
       for program in keepassxc-cli keepassxc-proxy; do
