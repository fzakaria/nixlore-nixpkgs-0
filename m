From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 82/82] swipeaerospace: fix build failure after Swift update
Date: Wed, 14 Oct 2026 12:58:28 +0000
Message-ID: <574002.patch.03cbbe8da920@nixpkgs.nixlore.dev>
In-Reply-To: <574002@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002/commits/03cbbe8da92072c92e7e005387f9055e7185d73e
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Swift 6.4 propagates the 27.0 SDK, which switches the implementation of
`@State` to a macro. The macros are not included in the SDK and require
another source such as apple-open-macros.
---
 pkgs/by-name/sw/swipeaerospace/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/sw/swipeaerospace/package.nix b/pkgs/by-name/sw/swipeaerospace/package.nix
index 6a9f87583341..b32afa3657f0 100644
--- a/pkgs/by-name/sw/swipeaerospace/package.nix
+++ b/pkgs/by-name/sw/swipeaerospace/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   lib,
   nix-update-script,
+  open-apple-macros,
   stdenv,
   swift,
 }:
@@ -119,6 +120,8 @@ stdenv.mkDerivation (finalAttrs: {
 
     swiftc \
       -I${lib.getDev blueSocket}/lib/swift/${stdenv.hostPlatform.swift.platform} \
+      -external-plugin-path ${open-apple-macros}/lib/swift/host/plugins#${open-apple-macros}/libexec/swift/plugins/OpenAppleMacrosServer \
+      -disable-sandbox \
       -O \
       -swift-version 5 \
       -parse-as-library \
