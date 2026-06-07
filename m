From: "Clara Engler" <cve@cve.cx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libressl: 4.2.1 -> 4.3.2
Date: Sun, 07 Jun 2026 16:51:43 +0000
Message-ID: <529196.patch.8731407cdbef@nixpkgs.nixlore.dev>
In-Reply-To: <529196@nixpkgs.nixlore.dev>
References: <529196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529196/commits/8731407cdbef0eca2221be59e7f7d8d66de8dae3
X-GitHub-Login: cvengler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently not based on #529192 although we probably want to apply it.

Also, the patch included in the other two versions is no longer required
because it got upstreamed.
---
 pkgs/by-name/li/libressl/default.nix | 5 +++++
 pkgs/by-name/li/libressl/package.nix | 4 ++--
 pkgs/top-level/all-packages.nix      | 1 +
 3 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libressl/default.nix b/pkgs/by-name/li/libressl/default.nix
index 7a266936f6c4..bb1249a2c344 100644
--- a/pkgs/by-name/li/libressl/default.nix
+++ b/pkgs/by-name/li/libressl/default.nix
@@ -144,4 +144,9 @@ in
       common-cmake-install-full-dirs-patch
     ];
   };
+
+  libressl_4_3 = generic {
+    version = "4.3.2";
+    hash = "sha256-7fAa7iTGXWnmqe/LnUS82mgv+dTzu72V55Th36kIR7U=";
+  };
 }
diff --git a/pkgs/by-name/li/libressl/package.nix b/pkgs/by-name/li/libressl/package.nix
index f9b05eb9555b..29dbda06f77d 100644
--- a/pkgs/by-name/li/libressl/package.nix
+++ b/pkgs/by-name/li/libressl/package.nix
@@ -1,5 +1,5 @@
 {
-  libressl_4_2,
+  libressl_4_3,
 }:
 
-libressl_4_2
+libressl_4_3
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b1dfe1e17ee6..b48aa4e183d5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6768,6 +6768,7 @@ with pkgs;
   inherit (callPackages ../by-name/li/libressl { })
     libressl_4_1
     libressl_4_2
+    libressl_4_3
     ;
 
   openssl = openssl_3_6;
