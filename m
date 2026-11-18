From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swiftPackages.swift-build: revert use of --strip-disallowed-xattrs
Date: Wed, 18 Nov 2026 14:33:29 +0000
Message-ID: <589938.patch.73e07ffa7156@nixpkgs.nixlore.dev>
In-Reply-To: <589938@nixpkgs.nixlore.dev>
References: <589938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589938/commits/73e07ffa7156292118475c217f1643656031e4fa
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of Swift Build 6.4.2, it passes this argument to `codesign` when the
deployment target is new enough. Since sigtool does not support it,
revert the change to allow Swift Build to continue to work on Darwin.
---
 .../compilers/swift/by-name/sw/swift-build/package.nix     | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-build/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift-build/package.nix
index 710f9e2fcab4..5ebf3068f456 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-build/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-build/package.nix
@@ -7,6 +7,7 @@
   darwin,
   diffutils,
   fetchFromGitHub,
+  fetchpatch2,
   gnumake,
   gnused,
   iconv,
@@ -113,6 +114,12 @@ stdenv.mkDerivation (finalAttrs: {
     (replaceVars ./patches/0006-Link-against-XCTest-from-swift-corelibs-xctest-even-.patch {
       inherit swift-corelibs-xctest;
     })
+    # Swift Build 6.4.2 started using `--strip-disallowed-xattrs` when code-signing, which `sigtool` does not support.
+    (fetchpatch2 {
+      url = "https://github.com/swiftlang/swift-build/commit/0b7017c164f0d4efc44c19175b7f7e5ac7296dcd.patch?full_index=1";
+      revert = true;
+      hash = "sha256-kO3ouwJ1nXmLsWXIw+5+Y6bMlvV5pYLB67VrnJKXuBk=";
+    })
   ];
 
   # FIXME: Make this a patch
