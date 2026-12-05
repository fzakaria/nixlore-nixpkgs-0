From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] openssl_oqs: drop
Date: Sat, 05 Dec 2026 22:49:40 +0000
Message-ID: <598125.patch.e11c4ae9d450@nixpkgs.nixlore.dev>
In-Reply-To: <598125@nixpkgs.nixlore.dev>
References: <598125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598125/commits/e11c4ae9d450312cb5174c0091ba9d9fd0b03de0
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was important during the upbringing of PQ crypto in OpenSSL, but with
OpenSSl 3.5 and later mainline is shipping with PQ-safe primitives.
---
 pkgs/top-level/aliases.nix      |  1 +
 pkgs/top-level/all-packages.nix | 16 ----------------
 2 files changed, 1 insertion(+), 16 deletions(-)

diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 00b9ed785762..0efbad8a4f29 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2148,6 +2148,7 @@ mapAliases {
   openssl_3_6 = throw "'openssl_3_6' has been removed, due to upstream end of life on 2026-11-01"; # Added 2026-10-25
   openssl_4_0 = throw "'openssl_4_0' has been removed, due to upstream end of life on 2027-05-14"; # Added 2026-10-23
   openssl_legacy = throw "'openssl_legacy' has been removed. It was a helper in the migration from OpenSSL 1.1 to 3.0 which is now obsolete"; # Added 2026-12-05
+  openssl_oqs = throw "'openssl_oqs' has been removed. It has been obsoleted by PQ crypto adoption in mainline OpenSSL 3.5+"; # Added 2026-12-05
   opensycl = throw "'opensycl' has been renamed to/replaced by 'adaptivecpp'"; # Converted to throw 2025-10-27
   opensyclWithRocm = throw "'opensyclWithRocm' has been renamed to/replaced by 'adaptivecppWithRocm'"; # Converted to throw 2025-10-27
   opentofu-ls = warnAlias "'opentofu-ls' has been renamed to 'tofu-ls'" tofu-ls; # Added 2025-06-10
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 18c15c6219e5..c61ccd58793a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5875,22 +5875,6 @@ with pkgs;
 
   openssl = openssl_3_5;
 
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
   inherit (callPackages ../development/libraries/openssl { })
     openssl_3_5
     openssl_4_1
