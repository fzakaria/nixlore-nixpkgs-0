From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keepassxc: fix withKeePassDocs = false
Date: Sat, 07 Nov 2026 13:13:03 +0000
Message-ID: <584475.patch.f639db011214@nixpkgs.nixlore.dev>
In-Reply-To: <584475@nixpkgs.nixlore.dev>
References: <584475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584475/commits/f639db01121467b71dbfce85241f16ea3351e0eb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If withKeePassDocs is set to false, the derivation would still split the doc and man outputs and would try to copy non-existent files there, failing the build. Additionally, the split outputs need not exist on Darwin, as the documentation is built into the app bundle.

This patch fixes both issues.

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
(cherry picked from commit 38f74c6acc853a6cbaa662d53345ea682455ea29)
---
 pkgs/by-name/ke/keepassxc/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ke/keepassxc/package.nix b/pkgs/by-name/ke/keepassxc/package.nix
index 119ea01d9c8d..06daaf5544bb 100644
--- a/pkgs/by-name/ke/keepassxc/package.nix
+++ b/pkgs/by-name/ke/keepassxc/package.nix
@@ -48,10 +48,13 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   __structuredAttrs = true;
+
   outputs = [
     "out"
-    "doc"
+  ]
+  ++ lib.optionals (withKeePassDocs && stdenv.hostPlatform.isLinux) [
     "man"
+    "doc"
   ];
 
   env = lib.optionalAttrs stdenv.cc.isClang {
@@ -135,10 +138,10 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   postInstall = lib.concatLines [
-    ''
+    (lib.optionalString (withKeePassDocs && stdenv.hostPlatform.isLinux) ''
       mkdir -p $doc/share/doc
       mv $out/share/keepassxc/docs/ $doc/share/doc/keepassxc
-    ''
+    '')
 
     (lib.optionalString stdenv.hostPlatform.isDarwin ''
       mkdir -p "$out/bin"
