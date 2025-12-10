From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nh: fix search
Date: Wed, 10 Dec 2025 00:25:51 +0000
Message-ID: <469449.patch.f6e6d7e38798@nixpkgs.nixlore.dev>
In-Reply-To: <469449@nixpkgs.nixlore.dev>
References: <469449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469449/commits/f6e6d7e387987924fe41ed4eb965b28569cc585e
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See: https://github.com/nix-community/nh/issues/501#issuecomment-3620877120

See also: https://github.com/nix-community/nh/commit/df9fdd6ac3f8bf5ea6f241ec5bb44d1a36e70272

(cherry picked from commit 1a358ae84330cab20403c8edd673d1d16ef0d127)
---
 pkgs/by-name/nh/nh/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/nh/nh/package.nix b/pkgs/by-name/nh/nh/package.nix
index d463f96a2d2c..2699bad2e981 100644
--- a/pkgs/by-name/nh/nh/package.nix
+++ b/pkgs/by-name/nh/nh/package.nix
@@ -5,6 +5,7 @@
   installShellFiles,
   makeBinaryWrapper,
   fetchFromGitHub,
+  fetchpatch,
   nix-update-script,
   nix-output-monitor,
   buildPackages,
@@ -16,7 +17,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "nh";
-  version = "4.2.0";
+  version = "4.2.0"; # Did you remove the patch below (and this comment)?
 
   src = fetchFromGitHub {
     owner = "nix-community";
@@ -25,6 +26,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-6n5SVO8zsdVTD691lri7ZcO4zpqYFU8GIvjI6dbxkA8=";
   };
 
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/nix-community/nh/commit/8bf323483166797a204579a43ed8810113eb128c.patch";
+      hash = "sha256-hg0LgDPjiPWR+1DRzqORv6QPlrds7ys4PTDXFw6PUoI=";
+    })
+  ];
+
   strictDeps = true;
 
   nativeBuildInputs = [
