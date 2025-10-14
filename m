From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/43] nss_3_114: drop
Date: Tue, 14 Oct 2025 04:44:40 +0000
Message-ID: <451864.patch.dd550ca29c83@nixpkgs.nixlore.dev>
In-Reply-To: <451864@nixpkgs.nixlore.dev>
References: <451864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451864/commits/dd550ca29c83022618967f6fa2e0d4e9654ad395
X-GitHub-Login: auscyber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No consumers of this package are left. They were Firefox and Thunderbird
 141-142.
---
 pkgs/build-support/build-mozilla-mach/default.nix | 3 ---
 pkgs/development/libraries/nss/3_114.nix          | 6 ------
 pkgs/top-level/all-packages.nix                   | 1 -
 3 files changed, 10 deletions(-)
 delete mode 100644 pkgs/development/libraries/nss/3_114.nix

diff --git a/pkgs/build-support/build-mozilla-mach/default.nix b/pkgs/build-support/build-mozilla-mach/default.nix
index 834654bee746..b578050bf8c9 100644
--- a/pkgs/build-support/build-mozilla-mach/default.nix
+++ b/pkgs/build-support/build-mozilla-mach/default.nix
@@ -89,7 +89,6 @@ in
   nasm,
   nspr,
   nss_esr,
-  nss_3_114,
   nss_3_115,
   nss_latest,
   onnxruntime,
@@ -578,8 +577,6 @@ buildStdenv.mkDerivation {
           nss_latest
         else if (lib.versionAtLeast version "143") then
           nss_3_115
-        else if (lib.versionAtLeast version "141") then
-          nss_3_114
         else
           nss_esr
       )
diff --git a/pkgs/development/libraries/nss/3_114.nix b/pkgs/development/libraries/nss/3_114.nix
deleted file mode 100644
index af578ffeb2e4..000000000000
--- a/pkgs/development/libraries/nss/3_114.nix
+++ /dev/null
@@ -1,6 +0,0 @@
-import ./generic.nix {
-  version = "3.114.1";
-  hash = "sha256-xs7G5MHOd6mPVpBfDd2fFG2qw+5KypBTPqErbl0zfrk=";
-  filename = "3_114.nix";
-  versionRegex = "NSS_(3)_(114)(?:_(\\d+))?_RTM";
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c5d04515ace3..7cc8d06f4ca1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8227,7 +8227,6 @@ with pkgs;
 
   nss_latest = callPackage ../development/libraries/nss/latest.nix { };
   nss_3_115 = callPackage ../development/libraries/nss/3_115.nix { };
-  nss_3_114 = callPackage ../development/libraries/nss/3_114.nix { };
   nss_esr = callPackage ../development/libraries/nss/esr.nix { };
   nss = nss_esr;
   nssTools = nss.tools;
