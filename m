From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.ms-dotnettools.csdevkit: switch to libxml2_13 that has patches for 5 CVEs
Date: Sun, 17 Aug 2025 12:10:18 +0000
Message-ID: <434468.patch.57d07ffc8165@nixpkgs.nixlore.dev>
In-Reply-To: <434468@nixpkgs.nixlore.dev>
References: <434468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434468/commits/57d07ffc8165801097b05ec87d9482a755ac8424
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/ms-dotnettools.csdevkit/default.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/ms-dotnettools.csdevkit/default.nix b/pkgs/applications/editors/vscode/extensions/ms-dotnettools.csdevkit/default.nix
index 78ad89046f74..32f898936bae 100644
--- a/pkgs/applications/editors/vscode/extensions/ms-dotnettools.csdevkit/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/ms-dotnettools.csdevkit/default.nix
@@ -7,7 +7,7 @@
   openssl,
   libz,
   glibc,
-  libxml2,
+  libxml2_13,
   libkrb5,
   patchelf,
 }:
@@ -51,7 +51,7 @@ vscode-utils.buildVscodeMarketplaceExtension {
     (lib.getLib glibc) # libgcc_s.so.1
     (lib.getLib icu) # libicui18n.so libicuuc.so
     (lib.getLib libkrb5) # libgssapi_krb5.so
-    (lib.getLib libxml2) # libxml2.so.2
+    (lib.getLib libxml2_13) # libxml2.so.2
     (lib.getLib libz) # libz.so.1
     (lib.getLib openssl) # libopenssl.so.3
     (lib.getLib stdenv.cc.cc) # libstdc++.so.6
@@ -121,10 +121,6 @@ vscode-utils.buildVscodeMarketplaceExtension {
             --add-needed libssl.so \
             "$file"
         done
-
-        # Fix libxml2 breakage. See https://github.com/NixOS/nixpkgs/pull/396195#issuecomment-2881757108
-        mkdir -p "$out/lib"
-        ln -s "${lib.getLib libxml2}/lib/libxml2.so" "$out/lib/libxml2.so.2"
       ''}
     )
   '';
