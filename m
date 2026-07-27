From: "Robert Oschwald" <roos@symentis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ptouch-print: Add missing argp-standalone arg for Darwin
Date: Mon, 27 Jul 2026 09:51:45 +0000
Message-ID: <546230.patch.f488e86f974d@nixpkgs.nixlore.dev>
In-Reply-To: <546230@nixpkgs.nixlore.dev>
References: <546230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546230/commits/f488e86f974d96bfc7f5c10de83e3f39d1f25eb8
X-GitHub-Login: robertoschwald
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

MacOS libc does not contain argp needed for cmake.
---
 pkgs/by-name/pt/ptouch-print/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/pt/ptouch-print/package.nix b/pkgs/by-name/pt/ptouch-print/package.nix
index 5c5437d69e72..f5e0abfe70e7 100644
--- a/pkgs/by-name/pt/ptouch-print/package.nix
+++ b/pkgs/by-name/pt/ptouch-print/package.nix
@@ -1,4 +1,5 @@
 {
+  argp-standalone,
   cmake,
   fetchgit,
   gd,
@@ -36,6 +37,9 @@ stdenv.mkDerivation {
     libpng
     zlib
     libusb1
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.isMusl) [
+    argp-standalone
   ];
 
   installPhase = ''
