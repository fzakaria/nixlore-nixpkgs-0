From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] openssl_oqs, openssl_legacy: migrate to mkPackageVariants
Date: Wed, 04 Mar 2026 17:17:11 +0000
Message-ID: <496617.patch.148ed514f2c4@nixpkgs.nixlore.dev>
In-Reply-To: <496617@nixpkgs.nixlore.dev>
References: <496617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496617/commits/148ed514f2c4ff35f50be306ea4cceb09af81566
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openssl/variants.nix | 75 ++++++++++++++++++----------
 pkgs/top-level/all-packages.nix      | 24 ++-------
 2 files changed, 53 insertions(+), 46 deletions(-)

diff --git a/pkgs/by-name/op/openssl/variants.nix b/pkgs/by-name/op/openssl/variants.nix
index 7345fcfc1eb4..9168dea657ee 100644
--- a/pkgs/by-name/op/openssl/variants.nix
+++ b/pkgs/by-name/op/openssl/variants.nix
@@ -1,8 +1,34 @@
 {
   lib,
   stdenv,
+  oqs-provider,
 }:
 
+let
+  v3_6 = {
+    version = "3.6.1";
+    hash = "sha256-sb/tzVson/Iq7ofJ1gD1FXZ+v0X3cWjLbWTyMfUYqC4=";
+    patches = [
+      ./3.0/nix-ssl-cert-file.patch
+      ./3.0/openssl-disable-kernel-detection.patch
+
+      (
+        if stdenv.hostPlatform.isDarwin then
+          ./3.5/use-etc-ssl-certs-darwin.patch
+        else
+          ./3.5/use-etc-ssl-certs.patch
+      )
+
+      # Don't cause ELF ABI mismatch on powerpc64
+      # https://github.com/openssl/openssl/issues/29815
+      ./3.5/openssl-aes-gcm-ppc-remove-localentry-directive.patch
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isMinGW [
+      ./3.6/mingw-define-netreset.patch
+    ]
+    ++ lib.optional stdenv.hostPlatform.isCygwin ./openssl-3.0.18-skip-dllmain-detach.patch;
+  };
+in
 {
   v1_1 = {
     version = "1.1.1w";
@@ -54,31 +80,7 @@
     ++ lib.optional stdenv.hostPlatform.isCygwin ./openssl-3.0.18-skip-dllmain-detach.patch;
   };
 
-  v3_6 = {
-    version = "3.6.1";
-    hash = "sha256-sb/tzVson/Iq7ofJ1gD1FXZ+v0X3cWjLbWTyMfUYqC4=";
-    patches =
-      [
-        ./3.0/nix-ssl-cert-file.patch
-        ./3.0/openssl-disable-kernel-detection.patch
-
-        (
-          if stdenv.hostPlatform.isDarwin then
-            ./3.5/use-etc-ssl-certs-darwin.patch
-          else
-            ./3.5/use-etc-ssl-certs.patch
-        )
-
-        # Don't cause ELF ABI mismatch on powerpc64
-        # https://github.com/openssl/openssl/issues/29815
-        ./3.5/openssl-aes-gcm-ppc-remove-localentry-directive.patch
-      ]
-      ++ lib.optionals stdenv.hostPlatform.isMinGW [
-        ./3.6/mingw-define-netreset.patch
-      ]
-      ++
-        lib.optional stdenv.hostPlatform.isCygwin ./openssl-3.0.18-skip-dllmain-detach.patch;
-  };
+  inherit v3_6;
 
   v4_0 = {
     version = "4.0.0";
@@ -95,4 +97,27 @@
       )
     ];
   };
+
+  oqs = v3_6 // {
+    overrideArgs = {
+      providers = [
+        {
+          name = "oqsprovider";
+          package = oqs-provider;
+        }
+      ];
+      autoloadProviders = true;
+      extraINIConfig = {
+        tls_system_default = {
+          Groups = "X25519MLKEM768:X25519:P-256:X448:P-521:ffdhe2048:ffdhe3072";
+        };
+      };
+    };
+  };
+
+  legacy = v3_6 // {
+    overrideArgs = {
+      conf = ./3.0/legacy.cnf;
+    };
+  };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3a32cbbf3ad5..91bbacd15b26 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7087,32 +7087,14 @@ with pkgs;
     libressl_4_2
     ;
 
-  openssl_oqs = openssl.override {
-    providers = [
-      {
-        name = "oqsprovider";
-        package = pkgs.oqs-provider;
-      }
-    ];
-    autoloadProviders = true;
-
-    extraINIConfig = {
-      tls_system_default = {
-        Groups = "X25519MLKEM768:X25519:P-256:X448:P-521:ffdhe2048:ffdhe3072";
-      };
-    };
-  };
-
-  openssl_legacy = openssl.override {
-    conf = ../by-name/op/openssl/3.0/legacy.cnf;
-  };
-
-  # Backward-compat aliases — prefer openssl.v1_1, openssl.v3, openssl.v3_5, openssl.v3_6, openssl.v4_0
+  # Backward-compat aliases — prefer openssl.v1_1, openssl.v3, openssl.v3_5, openssl.v3_6, openssl.v4_0, etc.
   openssl_1_1 = openssl.v1_1;
   openssl_3 = openssl.v3;
   openssl_3_5 = openssl.v3_5;
   openssl_3_6 = openssl.v3_6;
   openssl_4_0 = openssl.v4_0;
+  openssl_oqs = openssl.oqs;
+  openssl_legacy = openssl.legacy;
 
   pcre = callPackage ../development/libraries/pcre { };
   # pcre32 seems unused
