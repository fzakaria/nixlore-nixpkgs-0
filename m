From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ipv6calc: 4.4.0 -> 4.4.1
Date: Tue, 24 Nov 2026 08:14:01 +0000
Message-ID: <592474.patch.28e7ded83098@nixpkgs.nixlore.dev>
In-Reply-To: <592474@nixpkgs.nixlore.dev>
References: <592474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592474/commits/28e7ded83098efe15b7b0804f87404670f5c71d5
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The glibc 2.44 patch is included upstream.

Assisted-by: Claude Code
---
 pkgs/by-name/ip/ipv6calc/package.nix | 17 +++++------------
 1 file changed, 5 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ip/ipv6calc/package.nix b/pkgs/by-name/ip/ipv6calc/package.nix
index 4617c485a162..189854d02747 100644
--- a/pkgs/by-name/ip/ipv6calc/package.nix
+++ b/pkgs/by-name/ip/ipv6calc/package.nix
@@ -6,20 +6,19 @@
   ip2location-c,
   openssl,
   perl,
-  fetchpatch,
   libmaxminddb ? null,
   geolite-legacy ? null,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ipv6calc";
-  version = "4.4.0";
+  version = "4.4.1";
 
   src = fetchFromGitHub {
     owner = "pbiering";
     repo = "ipv6calc";
-    rev = finalAttrs.version;
-    sha256 = "sha256-+u+7XdW0bS3nE5djdy7I1/NHZdXU9QKukZAvTkWsCK0=";
+    tag = finalAttrs.version;
+    hash = "sha256-RN97lL+WY9jGyw/jvFnsB/7QqezW/O54hSO9WDLAPa8=";
   };
 
   buildInputs = [
@@ -31,14 +30,6 @@ stdenv.mkDerivation (finalAttrs: {
     perl
   ];
 
-  patches = [
-    # fix build w/ glibc-2.44
-    (fetchpatch {
-      url = "https://github.com/pbiering/ipv6calc/commit/9b6aebd3690d93b6c2f9efa9346ec72540b1a718.patch";
-      hash = "sha256-Y/XBMWdG2/Pfr/vZ2+RGYGj2JS3mWJwQGkXnKvXHArg=";
-    })
-  ];
-
   postPatch = ''
     patchShebangs *.sh */*.sh
     for i in {,databases/}lib/Makefile.in; do
@@ -78,7 +69,9 @@ stdenv.mkDerivation (finalAttrs: {
       Now only one utility is needed to do a lot.
     '';
     homepage = "http://www.deepspace6.net/projects/ipv6calc.html";
+    changelog = "https://github.com/pbiering/ipv6calc/blob/${finalAttrs.src.tag}/ChangeLog";
     license = lib.licenses.gpl2Only;
+    mainProgram = "ipv6calc";
     maintainers = with lib.maintainers; [ kamadorueda ];
     platforms = lib.platforms.linux;
   };
