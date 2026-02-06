From: "Nick Blumenauer" <nicknb@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keyfinder-cli: 1.1.2 -> 1.2.0
Date: Fri, 06 Feb 2026 15:16:58 +0000
Message-ID: <487647.patch.ff73638f0bce@nixpkgs.nixlore.dev>
In-Reply-To: <487647@nixpkgs.nixlore.dev>
References: <487647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487647/commits/ff73638f0bce6e9b8d3c7e9f9f9bf9917de549bc
X-GitHub-Login: fk29g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream switched to CMake, for which parallel building is enabled by
default. No need to specify that manually anymore.
---
 pkgs/by-name/ke/keyfinder-cli/package.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ke/keyfinder-cli/package.nix b/pkgs/by-name/ke/keyfinder-cli/package.nix
index 55f600863587..884874fed958 100644
--- a/pkgs/by-name/ke/keyfinder-cli/package.nix
+++ b/pkgs/by-name/ke/keyfinder-cli/package.nix
@@ -5,29 +5,32 @@
   ffmpeg,
   libkeyfinder,
   fftw,
+  cmake,
+  pkg-config,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "keyfinder-cli";
-  version = "1.1.2";
+  version = "1.2.0";
 
   src = fetchFromGitHub {
     repo = "keyfinder-cli";
     owner = "EvanPurkhiser";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-9/+wzPTaQ5PfPiqTZ5EuHdswXJgfgnvAul/FeeDbbJA=";
+    hash = "sha256-WdZ5jiq5bfwiq1RK4XDRhqh2gAukq3hLCA56K/f+84g=";
   };
 
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
   buildInputs = [
     ffmpeg
     libkeyfinder
     fftw
   ];
 
-  makeFlags = [ "PREFIX=$(out)" ];
-
-  enableParallelBuilding = true;
-
   meta = {
     inherit (finalAttrs.src.meta) homepage;
     description = "Musical key detection for digital audio (command-line tool)";
