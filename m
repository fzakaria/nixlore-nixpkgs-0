From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wpaperd: 1.2.1 -> 1.2.2
Date: Fri, 29 Aug 2025 02:51:08 +0000
Message-ID: <438101.patch.e9b9291f6ed0@nixpkgs.nixlore.dev>
In-Reply-To: <438101@nixpkgs.nixlore.dev>
References: <438101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438101/commits/e9b9291f6ed033d31aa443d9cdd9657dd7c84aa9
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/danyspin97/wpaperd/compare/1.2.1...1.2.2
---
 pkgs/by-name/wp/wpaperd/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/wp/wpaperd/package.nix b/pkgs/by-name/wp/wpaperd/package.nix
index 6e6ccc9466a6..b0579b1ff983 100644
--- a/pkgs/by-name/wp/wpaperd/package.nix
+++ b/pkgs/by-name/wp/wpaperd/package.nix
@@ -11,15 +11,15 @@
   scdoc,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "wpaperd";
-  version = "1.2.1";
+  version = "1.2.2";
 
   src = fetchFromGitHub {
     owner = "danyspin97";
     repo = "wpaperd";
-    rev = version;
-    hash = "sha256-mBdrOmS+e+Npei5+RmtbTkBCGR8L5O83hulNU1z0Akk=";
+    tag = finalAttrs.version;
+    hash = "sha256-6XVpjTdo/wI65Lzd02fjqir7a28EEBBp3794zLgxayY=";
   };
 
   cargoHash = "sha256-d8jzoNCn9J36SE4tQZ1orgOfFGbhVtHaaO940b3JxmQ=";
@@ -71,4 +71,4 @@ rustPlatform.buildRustPackage rec {
     ];
     mainProgram = "wpaperd";
   };
-}
+})
