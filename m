From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] go: enable strictDeps for bootstrap
Date: Fri, 04 Sep 2026 11:57:20 +0000
Message-ID: <559867.patch.da685c6c1671@nixpkgs.nixlore.dev>
In-Reply-To: <559867@nixpkgs.nixlore.dev>
References: <559867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559867/commits/da685c6c1671a59f2005d3b2b9757ad51ac01dcc
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/go/binary.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/compilers/go/binary.nix b/pkgs/development/compilers/go/binary.nix
index 2e02355dceec..2c8ae189b69c 100644
--- a/pkgs/development/compilers/go/binary.nix
+++ b/pkgs/development/compilers/go/binary.nix
@@ -4,6 +4,7 @@
   fetchurl,
   version,
   hashes,
+  bashNonInteractive,
 }:
 let
   platform = with stdenv.hostPlatform.go; "${GOOS}-${if GOARCH == "arm" then "armv6l" else GOARCH}";
@@ -16,9 +17,15 @@ stdenv.mkDerivation {
     sha256 = hashes.${platform} or (throw "Missing Go bootstrap hash for platform ${platform}");
   };
 
+  buildInputs = [
+    bashNonInteractive
+  ];
+
   # We must preserve the signature on Darwin
   dontStrip = stdenv.hostPlatform.isDarwin;
 
+  strictDeps = true;
+
   installPhase = ''
     runHook preInstall
     mkdir -p $out/share/go $out/bin
