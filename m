From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openssl_oqs: add meta.problems.removal
Date: Sun, 06 Dec 2026 19:34:30 +0000
Message-ID: <598426.patch.b86a133e685f@nixpkgs.nixlore.dev>
In-Reply-To: <598426@nixpkgs.nixlore.dev>
References: <598426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598426/commits/b86a133e685fdc1de8306a68fd47f54cbd5cdb46
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 32 +++++++++++++++++++-------------
 1 file changed, 19 insertions(+), 13 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 605a9369b4a3..822493f37fa3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5865,21 +5865,27 @@ with pkgs;
 
   openssl = openssl_3_5;
 
-  openssl_oqs = openssl.override {
-    providers = [
-      {
-        name = "oqsprovider";
-        package = pkgs.oqs-provider;
-      }
-    ];
-    autoloadProviders = true;
+  openssl_oqs =
+    (openssl.override {
+      providers = [
+        {
+          name = "oqsprovider";
+          package = pkgs.oqs-provider;
+        }
+      ];
+      autoloadProviders = true;
 
-    extraINIConfig = {
-      tls_system_default = {
-        Groups = "X25519MLKEM768:X25519:P-256:X448:P-521:ffdhe2048:ffdhe3072";
+      extraINIConfig = {
+        tls_system_default = {
+          Groups = "X25519MLKEM768:X25519:P-256:X448:P-521:ffdhe2048:ffdhe3072";
+        };
       };
-    };
-  };
+    }).overrideAttrs
+      (prevAttrs: {
+        meta = prevAttrs.meta // {
+          problems.removal.message = "This package has been removed on unstable. It has been obsoleted by PQ crypto adoption in mainline OpenSSL 3.5+";
+        };
+      });
 
   openssl_legacy = openssl.override {
     conf = ../development/libraries/openssl/openssl_legacy.cnf;
