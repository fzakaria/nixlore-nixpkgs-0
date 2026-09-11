From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] openssl_4_1: init at 4.1.0
Date: Fri, 11 Sep 2026 12:36:24 +0000
Message-ID: <562276.patch.7a766c22822b@nixpkgs.nixlore.dev>
In-Reply-To: <562276@nixpkgs.nixlore.dev>
References: <562276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562276/commits/7a766c22822b111a616792676f0e94a53d1511ab
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/openssl/default.nix | 37 +++++++++++++------
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 26 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index 83f8bc57ee5a..e795ab26da36 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -387,7 +387,7 @@ let
         changelog = "https://github.com/openssl/openssl/blob/openssl-${version}/CHANGES.md";
         donationPage = "https://openssl.foundation/donate/ways-to-give";
         description = "Cryptographic library that implements the SSL and TLS protocols";
-        license = lib.licenses.openssl;
+        license = lib.licenses.asl20;
         mainProgram = "openssl";
         maintainers = with lib.maintainers; [ thillux ];
         teams = [ lib.teams.security-review ];
@@ -434,10 +434,6 @@ in
     ];
 
     withDocs = true;
-
-    extraMeta = {
-      license = lib.licenses.asl20;
-    };
   };
 
   openssl_3_6 = common {
@@ -463,10 +459,6 @@ in
     ];
 
     withDocs = true;
-
-    extraMeta = {
-      license = lib.licenses.asl20;
-    };
   };
 
   openssl_4_0 = common {
@@ -492,9 +484,30 @@ in
     ];
 
     withDocs = true;
+  };
+
+  openssl_4_1 = common {
+    version = "4.1.0";
+    hash = "sha256-UMF7r1TLAI9s5C1Q3rSygFChqtcRY2yr1LJBx+kMwv0=";
+
+    patches = [
+      # Support for NIX_SSL_CERT_FILE, motivation:
+      # https://github.com/NixOS/nixpkgs/commit/942dbf89c6120cb5b52fb2ab456855d1fbf2994e
+      ./3.5/nix-ssl-cert-file.patch
 
-    extraMeta = {
-      license = lib.licenses.asl20;
-    };
+      # openssl will only compile in KTLS if the current kernel supports it.
+      # This patch disables build-time detection.
+      ./3.5/openssl-disable-kernel-detection.patch
+
+      # Look up SSL certificates in /etc rather than the immutable installation directory
+      (
+        if stdenv.hostPlatform.isDarwin then
+          ./3.5/use-etc-ssl-certs-darwin.patch
+        else
+          ./3.5/use-etc-ssl-certs.patch
+      )
+    ];
+
+    withDocs = true;
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5e17c94ab66c..b8df606a92ba 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6303,6 +6303,7 @@ with pkgs;
     openssl_3_5
     openssl_3_6
     openssl_4_0
+    openssl_4_1
     ;
 
   # pcre32 seems unused
