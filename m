From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] netcap: 0.6.11 -> 0.7.0
Date: Thu, 23 Oct 2025 14:41:43 +0000
Message-ID: <454929.patch.7534752f802e@nixpkgs.nixlore.dev>
In-Reply-To: <454929@nixpkgs.nixlore.dev>
References: <454929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454929/commits/7534752f802ea7b5bfaec36c8c4b5a0bc6d5eb62
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netcap/ndpi_4_0.nix | 32 -----------------------------
 pkgs/by-name/ne/netcap/package.nix  | 12 +++++------
 2 files changed, 6 insertions(+), 38 deletions(-)
 delete mode 100644 pkgs/by-name/ne/netcap/ndpi_4_0.nix

diff --git a/pkgs/by-name/ne/netcap/ndpi_4_0.nix b/pkgs/by-name/ne/netcap/ndpi_4_0.nix
deleted file mode 100644
index 8f63ddcc337a..000000000000
--- a/pkgs/by-name/ne/netcap/ndpi_4_0.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-  ndpi,
-  fetchFromGitHub,
-  lib,
-  stdenv,
-  autoreconfHook,
-  autoconf,
-  automake,
-  fixDarwinDylibNames,
-}:
-
-ndpi.overrideAttrs (
-  finalAttrs: prevAttrs: {
-    version = "4.0";
-
-    src = fetchFromGitHub {
-      inherit (prevAttrs.src) owner repo;
-      tag = finalAttrs.version;
-      hash = "sha256-vWx6IVyxPJBgOkXpHdnvstvDGJbAtndFPtowpjLd32o=";
-    };
-
-    configureScript = "./autogen.sh";
-
-    nativeBuildInputs =
-      lib.remove autoreconfHook prevAttrs.nativeBuildInputs
-      ++ [
-        autoconf
-        automake
-      ]
-      ++ lib.optionals stdenv.hostPlatform.isDarwin [ fixDarwinDylibNames ];
-  }
-)
diff --git a/pkgs/by-name/ne/netcap/package.nix b/pkgs/by-name/ne/netcap/package.nix
index da71033b90e1..43debb87bbe2 100644
--- a/pkgs/by-name/ne/netcap/package.nix
+++ b/pkgs/by-name/ne/netcap/package.nix
@@ -8,24 +8,22 @@
   libprotoident,
   libflowmanager,
   libtrace,
+  ndpi,
   versionCheckHook,
   nix-update-script,
 }:
-let
-  ndpi = callPackage ./ndpi_4_0.nix { };
-in
 buildGoModule (finalAttrs: {
   pname = "netcap";
-  version = "0.6.11";
+  version = "0.7.0";
 
   src = fetchFromGitHub {
     owner = "dreadl0ck";
     repo = "netcap";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SCBKOIC/s+rfrVWmryp9EBp7ARpZZcxymsnZWtEHrhk=";
+    hash = "sha256-6Uc6xx14Ye1PK7iwRSwKCUkXZLGI7kEiw4kOueGYc9A=";
   };
 
-  vendorHash = "sha256-MvHrJLhcFA0fEgK+YT0rwI6wIwTGMcLWQt6AYkx1eZM=";
+  vendorHash = "sha256-AwColblpH/2zQOxLwiICw+8HSl1qOCVNVqBuCTYTatI=";
 
   subPackages = [ "cmd" ];
 
@@ -43,6 +41,8 @@ buildGoModule (finalAttrs: {
     "-s -w"
   ];
 
+  env.GOWORK = "off";
+
   tags = lib.optionals (!withDpi) [
     "nodpi"
   ];
