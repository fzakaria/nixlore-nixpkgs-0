From: "Ruud van Asseldonk" <dev@ruuda.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] libressl_4_2: drop unsupported version
Date: Wed, 04 Nov 2026 22:42:36 +0000
Message-ID: <583359.patch.8b90bccb5c6a@nixpkgs.nixlore.dev>
In-Reply-To: <583359@nixpkgs.nixlore.dev>
References: <583359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583359/commits/8b90bccb5c6ae94da347beb143dc741cebb3a96d
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LibreSSL 4.2 was introduced with OpenBSD 7.8 in October 2025. Now one
year later, it is no longer supported. There was a release very recently
still, but we have 4.3 and 4.4 now and 4.2 was not the default, so I
don't see the need to continue to package it.
---
 pkgs/by-name/li/libressl/default.nix | 25 -------------------------
 pkgs/top-level/all-packages.nix      |  1 -
 2 files changed, 26 deletions(-)

diff --git a/pkgs/by-name/li/libressl/default.nix b/pkgs/by-name/li/libressl/default.nix
index 2d694805fcca..718d7169fc3d 100644
--- a/pkgs/by-name/li/libressl/default.nix
+++ b/pkgs/by-name/li/libressl/default.nix
@@ -143,33 +143,8 @@ let
         identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "openbsd" version;
       };
     };
-
-  # https://github.com/libressl/portable/pull/1206
-  # This got merged in February 2026 and is included as of LibreSSL 4.3.0.
-  common-cmake-install-full-dirs-patch = fetchpatch {
-    url = "https://github.com/libressl/portable/commit/a15ea0710398eaeed3be53cf643e80a1e80c981d.patch";
-    hash = "sha256-Mlf4SrGCCqALQicbGtmVGdkdfcE8DEGYkOuVyG2CozM=";
-  };
-
-  # https://github.com/libressl/portable/issues/1295
-  # https://github.com/libressl/portable/pull/1303
-  tls-default-ca-patch = fetchpatch {
-    url = "https://github.com/libressl/portable/commit/c85e07d0d68129fc1b1c9039b266099c8d735c3d.patch";
-    hash = "sha256-oNL3v8Ef1HrayXn+/3T4UhHLJos8eVMlqebVyaxnWVo=";
-  };
 in
 {
-  # 4.2 was released October 2025 and will become unsupported on October 22,
-  # 2026, one year after the release of OpenBSD 7.8.
-  libressl_4_2 = generic {
-    version = "4.2.3";
-    hash = "sha256-QGPmWbx5VzFG0PqrAa0odi9RQazcOd8pJH/CVarfGHw=";
-    patches = [
-      common-cmake-install-full-dirs-patch
-      tls-default-ca-patch
-    ];
-  };
-
   # 4.3 was released April 2026 and will become unsupported on May 19, 2027,
   # one year after the release of OpenBSD 7.9.
   libressl_4_3 = generic {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 95ffeaca9d9d..a04982f75e38 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6076,7 +6076,6 @@ with pkgs;
   zunclient = with python313Packages; toPythonApplication python-zunclient;
 
   inherit (callPackages ../by-name/li/libressl { })
-    libressl_4_2
     libressl_4_3
     libressl_4_4
     ;
