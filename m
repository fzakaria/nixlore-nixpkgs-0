From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] dockutil: remove obsolete Swift constructs
Date: Sun, 30 Aug 2026 03:43:37 +0000
Message-ID: <557896.patch.7d50bf1b3287@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896/commits/7d50bf1b3287d0996fca3a4df0e8ec2b25655cae
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new Swift packaging no longer requires using a custom stdenv.
---
 pkgs/by-name/do/dockutil/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/do/dockutil/package.nix b/pkgs/by-name/do/dockutil/package.nix
index 9d770bc4bbac..e9ee0e77057f 100644
--- a/pkgs/by-name/do/dockutil/package.nix
+++ b/pkgs/by-name/do/dockutil/package.nix
@@ -7,7 +7,6 @@
   swift,
   swiftpm,
   swiftpm2nix,
-  swiftPackages,
   libarchive,
   p7zip,
   # Building from source on x86_64 fails (among other things) due to:
@@ -30,7 +29,7 @@ let
     platforms = lib.platforms.darwin;
   };
 
-  buildFromSource = swiftPackages.stdenv.mkDerivation (finalAttrs: {
+  buildFromSource = stdenv.mkDerivation (finalAttrs: {
     inherit pname version meta;
 
     src = fetchFromGitHub {
