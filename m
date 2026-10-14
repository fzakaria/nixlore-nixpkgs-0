From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 77/82] rectangle: fix build failure after Swift update
Date: Wed, 14 Oct 2026 12:58:23 +0000
Message-ID: <574002.patch.8bd8dfaa8728@nixpkgs.nixlore.dev>
In-Reply-To: <574002@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002/commits/8bd8dfaa87280f1d3ece2a0e957b37858350ea49
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Swift 6.4 propagates the 27.0 SDK, which switches the implementation of
`@State` to a macro. The macros are not included in the SDK and require
another source such as apple-open-macros.
---
 pkgs/by-name/re/rectangle/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/re/rectangle/package.nix b/pkgs/by-name/re/rectangle/package.nix
index 5440b05aa691..c2af16d217f2 100644
--- a/pkgs/by-name/re/rectangle/package.nix
+++ b/pkgs/by-name/re/rectangle/package.nix
@@ -7,6 +7,7 @@
   ibtool,
   makeWrapper,
   nix-update-script,
+  open-apple-macros,
   swift,
   stdenv,
 }:
@@ -215,6 +216,8 @@ stdenv.mkDerivation (finalAttrs: {
       -module-name Rectangle \
       -import-objc-header Rectangle/Rectangle-Bridging-Header.h \
       -I "$buildDir" -L "$buildDir" \
+      -external-plugin-path ${open-apple-macros}/lib/swift/host/plugins#${open-apple-macros}/libexec/swift/plugins/OpenAppleMacrosServer \
+      -disable-sandbox \
       -Xcc -fmodule-map-file="$buildDir/MAS_headers/MASShortcut/module.modulemap" \
       -Xcc -I"$buildDir/MAS_headers" \
       -lSparkle -lMASShortcut \
