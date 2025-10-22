From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/22] darwin.AvailabilityVersions: 143.6 -> 151
Date: Wed, 22 Oct 2025 00:37:26 +0000
Message-ID: <454402.patch.d7a496039aef@nixpkgs.nixlore.dev>
In-Reply-To: <454402@nixpkgs.nixlore.dev>
References: <454402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454402/commits/d7a496039aefc03e359b5b141946333da2735278
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/apple-oss-distributions/AvailabilityVersions/compare/AvailabilityVersions-143.6...AvailabilityVersions-151
---
 .../apple-source-releases/AvailabilityVersions/package.nix   | 3 +++
 .../0001-Support-setting-an-upper-bound-on-versions.patch    | 5 ++---
 pkgs/os-specific/darwin/apple-source-releases/versions.json  | 4 ++--
 3 files changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/AvailabilityVersions/package.nix b/pkgs/os-specific/darwin/apple-source-releases/AvailabilityVersions/package.nix
index dadafd43edcb..8cd1ee632f2b 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/AvailabilityVersions/package.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/AvailabilityVersions/package.nix
@@ -4,6 +4,7 @@
   buildPackages,
   mkAppleDerivation,
   unifdef,
+  bashNonInteractive,
 }:
 
 let
@@ -19,6 +20,7 @@ mkAppleDerivation (finalAttrs: {
     ./patches/0001-Support-setting-an-upper-bound-on-versions.patch
   ];
 
+  buildInputs = [ bashNonInteractive ];
   nativeBuildInputs = [ unifdef ];
 
   buildPhase = ''
@@ -63,6 +65,7 @@ mkAppleDerivation (finalAttrs: {
       Availability.h
       AvailabilityInternal.h
       AvailabilityInternalLegacy.h
+      AvailabilityInternalPrivate.h
       AvailabilityMacros.h
       AvailabilityVersions.h
       os/availability.h
diff --git a/pkgs/os-specific/darwin/apple-source-releases/AvailabilityVersions/patches/0001-Support-setting-an-upper-bound-on-versions.patch b/pkgs/os-specific/darwin/apple-source-releases/AvailabilityVersions/patches/0001-Support-setting-an-upper-bound-on-versions.patch
index 6dcf8eef3619..d1d4673e2d72 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/AvailabilityVersions/patches/0001-Support-setting-an-upper-bound-on-versions.patch
+++ b/pkgs/os-specific/darwin/apple-source-releases/AvailabilityVersions/patches/0001-Support-setting-an-upper-bound-on-versions.patch
@@ -189,10 +189,10 @@ index 8ebd250..5bb9edb 100755
              if platform.bleached:
                  output.write(f"#ifndef __APPLE_BLEACH_SDK__\n")
              writeDefines(platformString, platformString, platform.versioned)
-@@ -326,9 +351,9 @@ static const std::array<VersionSetEntry, {}> sVersionMap = {{{{
-         output.write(f" #endif /* __has_attribute(availability) */\n")
+@@ -327,9 +352,9 @@ static const std::array<VersionSetEntry, {}> sVersionMap = {{{{
          output.write(f"#endif /* defined(__has_feature) && defined(__has_attribute) */\n")
      def AVAILABILITY_MACRO_IMPL(self, output, prefix, dispatcher, **optionals):
+         av_version_hash = zlib.adler32(avVersion.encode()) # This does not need to cryptographically secure as it is meant to detect accidental failures
 -        count = len(versions.platforms())
 -        for platformString in versions.platforms():
 -            platform = versions.platforms()[platformString]
@@ -241,4 +241,3 @@ index 8ebd250..5bb9edb 100755
          if getattr(args, platform, None):
 -- 
 2.45.2
-
diff --git a/pkgs/os-specific/darwin/apple-source-releases/versions.json b/pkgs/os-specific/darwin/apple-source-releases/versions.json
index 030b12da8311..07b64a975120 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/versions.json
+++ b/pkgs/os-specific/darwin/apple-source-releases/versions.json
@@ -1,7 +1,7 @@
 {
   "AvailabilityVersions": {
-    "hash": "sha256-PT54BPSRkQiIHrpxZCdjo6XvNuWxESabLndCBYjulfs=",
-    "version": "143.6"
+    "hash": "sha256-eQ46qHk4AuHA+hRZq1IG2UtvZr/X2vtlOvi6hnG+FyA=",
+    "version": "151"
   },
   "Csu": {
     "hash": "sha256-l8RI8aiin7ovZuoDh54thDmd/b502w+dtjN5ZoISZBg=",
