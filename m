From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] {nh,nh-unwrapped}: fix search
Date: Tue, 09 Dec 2025 00:47:19 +0000
Message-ID: <469136.patch.1a358ae84330@nixpkgs.nixlore.dev>
In-Reply-To: <469136@nixpkgs.nixlore.dev>
References: <469136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469136/commits/1a358ae84330cab20403c8edd673d1d16ef0d127
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See: https://github.com/nix-community/nh/issues/501#issuecomment-3620877120

See also: https://github.com/nix-community/nh/commit/df9fdd6ac3f8bf5ea6f241ec5bb44d1a36e70272
---
 pkgs/by-name/nh/nh-unwrapped/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/nh/nh-unwrapped/package.nix b/pkgs/by-name/nh/nh-unwrapped/package.nix
index 862d32fd7960..3eb80209f879 100644
--- a/pkgs/by-name/nh/nh-unwrapped/package.nix
+++ b/pkgs/by-name/nh/nh-unwrapped/package.nix
@@ -4,12 +4,13 @@
   rustPlatform,
   installShellFiles,
   fetchFromGitHub,
+  fetchpatch,
   nix-update-script,
   buildPackages,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "nh-unwrapped";
-  version = "4.2.0";
+  version = "4.2.0"; # Did you remove the patch below (and this comment)?
 
   src = fetchFromGitHub {
     owner = "nix-community";
@@ -18,6 +19,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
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
