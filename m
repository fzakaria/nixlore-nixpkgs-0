From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.licenses: remove `openssl`
Date: Thu, 15 Oct 2026 13:17:39 +0000
Message-ID: <574451.patch.bf24e551941a@nixpkgs.nixlore.dev>
In-Reply-To: <574451@nixpkgs.nixlore.dev>
References: <574451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574451/commits/bf24e551941ada57b66943c6c6222fa2b76c340d
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses/licenses.nix                      |  5 -----
 pkgs/development/libraries/openssl/default.nix | 14 +-------------
 2 files changed, 1 insertion(+), 18 deletions(-)

diff --git a/lib/licenses/licenses.nix b/lib/licenses/licenses.nix
index 1d4f27c99aa5..624c32db23c6 100644
--- a/lib/licenses/licenses.nix
+++ b/lib/licenses/licenses.nix
@@ -1344,11 +1344,6 @@ lib.mapAttrs mkLicense (
       fullName = "Open LDAP Public License v2.8";
     };
 
-    openssl = {
-      spdxId = "OpenSSL";
-      fullName = "OpenSSL License";
-    };
-
     opubl = {
       spdxId = "OPUBL-1.0";
       fullName = "Open Publication License v1.0";
diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index 83f8bc57ee5a..317b05cd47e5 100644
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
@@ -492,9 +484,5 @@ in
     ];
 
     withDocs = true;
-
-    extraMeta = {
-      license = lib.licenses.asl20;
-    };
   };
 }
